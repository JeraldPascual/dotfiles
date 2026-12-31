# dotfiles

Windows configuration files.

## Layout

- `git/.gitconfig` — Git defaults (placeholders for local paths and signing keys)
- `bash/` — Git Bash and MinTTY (`.bashrc`, `.bash_profile`, `.minttyrc`)
- `windows-terminal/settings.json` — Windows Terminal settings
- `vscode/` — VS Code settings and keybindings
- `powershell/Microsoft.PowerShell_profile.ps1` — starter PowerShell profile
- `agy/` — sanitized Gemini/Antigravity CLI configs (`config.json`, `hooks.json`, `mcp_config.json`, `settings.json`, `statusline.config.json`; no OAuth tokens, sessions, or logs)
- `obsidian/` — vault settings JSONs, CSS snippets, and sanitized plugin `data.json` files (no `workspace*.json`, plugin binaries, themes, API keys, or conflict copies)
- `glazewm/config.yaml` — GlazeWM tiling window manager config (auto-starts Zebar)
- `raycast/` — notes only (`extensions/node_modules` excluded)
- `scoop/scoopfile.json` — exported Scoop buckets and apps (`glazewm`, `yazi`, `zebar`; Windows `brew bundle`)
- `bless.HC` — workstation initialization
- `sync.ps1` — copy-based sync script (no admin or Developer Mode required)

## New Windows Setup

1. Install Scoop (PowerShell, no admin needed):

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
Invoke-RestMethod -Uri https://get.scoop.sh | Invoke-Expression
```

2. Clone this repo:

```powershell
git clone https://github.com/JeraldPascual/dotfiles.git "$env:USERPROFILE\Documents\developer\projects\dotfiles"
cd "$env:USERPROFILE\Documents\developer\projects\dotfiles"
```

3. Apply configs and restore Scoop packages:

```powershell
.\sync.ps1 -Apply
scoop import .\scoop\scoopfile.json
```

4. Fill in local placeholders after applying:
   - `~/.gitconfig`: `<YOUR_NAME>`, `<YOUR_EMAIL>`, signing key paths, `gh.exe` path
   - `%APPDATA%\Code\User\settings.json`: `<YOUR_GCP_PROJECT_ID>`
   - `~/.gemini/config/config.json`: `<YOUR_HOSTNAME>`
   - `~/.gemini/antigravity-cli/settings.json`: `<YOUR_WORKSPACE_PATHS>`

5. One-time manual steps:
   - Update `$ObsidianVault` in `sync.ps1` if your Google Drive uses a different drive letter.
   - Install the plugins listed in `obsidian/community-plugins.json`, then optionally copy `obsidian/plugins/<id>/data.json` into your vault (and re-enter any blanked API keys).
   - Sign in to `agy` / GitHub CLI (`gh auth login`).

## Sync Usage

Export live configs into this repo:

```powershell
.\sync.ps1 -Export
```

Apply repo configs to your machine:

```powershell
.\sync.ps1 -Apply
```

Review `git diff` before committing to ensure no local paths, emails, or project IDs slip in.
