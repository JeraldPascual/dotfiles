param(
    [switch]$Export,
    [switch]$Apply
)

$ErrorActionPreference = 'Stop'

if ($Export -eq $Apply) {
    Write-Host "Usage: .\sync.ps1 -Export   OR   .\sync.ps1 -Apply" -ForegroundColor Yellow
    exit 1
}

$RepoRoot = $PSScriptRoot

$ObsidianVault = "G:\My Drive\Obsidian\A Main World\.obsidian"

$Mappings = @(
    @{ Repo = "git\.gitconfig";                          Live = "$env:USERPROFILE\.gitconfig" }
    @{ Repo = "bash\.bashrc";                            Live = "$env:USERPROFILE\.bashrc" }
    @{ Repo = "bash\.bash_profile";                      Live = "$env:USERPROFILE\.bash_profile" }
    @{ Repo = "bash\.minttyrc";                          Live = "$env:USERPROFILE\.minttyrc" }
    @{ Repo = "windows-terminal\settings.json";          Live = "$env:LOCALAPPDATA\Packages\Microsoft.WindowsTerminal_8wekyb3d8bbwe\LocalState\settings.json" }
    @{ Repo = "vscode\settings.json";                    Live = "$env:APPDATA\Code\User\settings.json" }
    @{ Repo = "vscode\keybindings.json";                 Live = "$env:APPDATA\Code\User\keybindings.json" }
    @{ Repo = "powershell\Microsoft.PowerShell_profile.ps1"; Live = $PROFILE }
    @{ Repo = "obsidian\app.json";                       Live = "$ObsidianVault\app.json" }
    @{ Repo = "obsidian\appearance.json";                Live = "$ObsidianVault\appearance.json" }
    @{ Repo = "obsidian\community-plugins.json";         Live = "$ObsidianVault\community-plugins.json" }
    @{ Repo = "obsidian\core-plugins.json";              Live = "$ObsidianVault\core-plugins.json" }
    @{ Repo = "obsidian\daily-notes.json";               Live = "$ObsidianVault\daily-notes.json" }
    @{ Repo = "obsidian\graph.json";                     Live = "$ObsidianVault\graph.json" }
    @{ Repo = "obsidian\hotkeys.json";                   Live = "$ObsidianVault\hotkeys.json" }
    @{ Repo = "obsidian\templates.json";                 Live = "$ObsidianVault\templates.json" }
    @{ Repo = "obsidian\types.json";                     Live = "$ObsidianVault\types.json" }
    @{ Repo = "agy\config.json";                         Live = "$env:USERPROFILE\.gemini\config\config.json" }
    @{ Repo = "agy\hooks.json";                          Live = "$env:USERPROFILE\.gemini\config\hooks.json" }
    @{ Repo = "agy\mcp_config.json";                     Live = "$env:USERPROFILE\.gemini\config\mcp_config.json" }
    @{ Repo = "agy\settings.json";                       Live = "$env:USERPROFILE\.gemini\antigravity-cli\settings.json" }
    @{ Repo = "agy\statusline.config.json";              Live = "$env:USERPROFILE\.agy-powerline\statusline.config.json" }
    @{ Repo = "glazewm\config.yaml";                     Live = "$env:USERPROFILE\.glzr\glazewm\config.yaml" }
)

foreach ($item in $Mappings) {
    $repoPath = Join-Path $RepoRoot $item.Repo
    $livePath = $item.Live

    if ($Export) {
        if (-not (Test-Path $livePath)) {
            Write-Host "[skip] Missing live file: $livePath" -ForegroundColor DarkGray
            continue
        }
        $destDir = Split-Path -Parent $repoPath
        if (-not (Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }
        Copy-Item -Path $livePath -Destination $repoPath -Force
        Write-Host "[export] $livePath -> $($item.Repo)" -ForegroundColor Green
    }
    elseif ($Apply) {
        if (-not (Test-Path $repoPath)) {
            Write-Host "[skip] Missing repo file: $($item.Repo)" -ForegroundColor DarkGray
            continue
        }
        $destDir = Split-Path -Parent $livePath
        if (-not (Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }
        Copy-Item -Path $repoPath -Destination $livePath -Force
        Write-Host "[apply] $($item.Repo) -> $livePath" -ForegroundColor Cyan
    }
}

if ($Export) {
    $liveSnippets = Join-Path $ObsidianVault "snippets"
    if (Test-Path $liveSnippets) {
        $repoSnippets = Join-Path $RepoRoot "obsidian\snippets"
        if (-not (Test-Path $repoSnippets)) { New-Item -ItemType Directory -Path $repoSnippets -Force | Out-Null }
        Copy-Item -Path "$liveSnippets\*.css" -Destination $repoSnippets -Force
        Write-Host "[export] $liveSnippets\*.css -> obsidian\snippets\" -ForegroundColor Green
    }
    $livePlugins = Join-Path $ObsidianVault "plugins"
    if (Test-Path $livePlugins) {
        $sensitiveKeys = @('apiKey', 'naverClientSecret', 'pixabayApiKey', 'pexelsApiKey', 'clientSecret', 'secret', 'token', 'password')
        $repoPlugins = Join-Path $RepoRoot "obsidian\plugins"
        Get-ChildItem $livePlugins -Directory | ForEach-Object {
            $src = Join-Path $_.FullName "data.json"
            if (-not (Test-Path $src)) { return }
            $raw = Get-Content $src -Raw
            foreach ($k in $sensitiveKeys) {
                $raw = [regex]::Replace($raw, '("' + [regex]::Escape($k) + '"\s*:\s*)"([^"]+)"', '$1""')
            }
            $destDir = Join-Path $repoPlugins $_.Name
            if (-not (Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }
            Set-Content -Path (Join-Path $destDir "data.json") -Value $raw -Encoding UTF8 -NoNewline
        }
        Write-Host "[export] sanitized plugin data.json files -> obsidian\plugins\" -ForegroundColor Green
    }
    if (Get-Command scoop -ErrorAction SilentlyContinue) {
        $scoopDir = Join-Path $RepoRoot "scoop"
        if (-not (Test-Path $scoopDir)) { New-Item -ItemType Directory -Path $scoopDir -Force | Out-Null }
        $scoopFile = Join-Path $scoopDir "scoopfile.json"
        scoop export | Set-Content -Path $scoopFile -Encoding UTF8
        Write-Host "[export] scoop export -> scoop\scoopfile.json" -ForegroundColor Green
    } else {
        Write-Host "[skip] scoop not found in PATH" -ForegroundColor DarkGray
    }
    Write-Host "`nDone. Run 'git diff' and scrub any personal paths, emails, or tokens before committing." -ForegroundColor Yellow
} else {
    $repoSnippets = Join-Path $RepoRoot "obsidian\snippets"
    if ((Test-Path $repoSnippets) -and (Test-Path $ObsidianVault)) {
        $liveSnippets = Join-Path $ObsidianVault "snippets"
        if (-not (Test-Path $liveSnippets)) { New-Item -ItemType Directory -Path $liveSnippets -Force | Out-Null }
        Copy-Item -Path "$repoSnippets\*.css" -Destination $liveSnippets -Force
        Write-Host "[apply] obsidian\snippets\*.css -> $liveSnippets" -ForegroundColor Cyan
    }
    $repoPlugins = Join-Path $RepoRoot "obsidian\plugins"
    if (Test-Path $repoPlugins) {
        Write-Host "[note] Plugin data.json files are not auto-applied (to avoid overwriting live API keys). Copy manually on a fresh install." -ForegroundColor DarkGray
    }
    $scoopFile = Join-Path $RepoRoot "scoop\scoopfile.json"
    if (Test-Path $scoopFile) {
        Write-Host "[note] To restore Scoop packages manually, run: scoop import `"$scoopFile`"" -ForegroundColor DarkGray
    }
    Write-Host "`nDone. Restart your terminal/editor for changes to take effect." -ForegroundColor Green
}
