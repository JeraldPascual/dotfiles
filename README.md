# dotfiles

Windows configuration files.

## Layout

- `git/.gitconfig` — Git defaults (placeholders for local paths and signing keys)
- `bash/` — Git Bash and MinTTY (`.bashrc`, `.bash_profile`, `.minttyrc`)
- `windows-terminal/settings.json` — Windows Terminal settings
- `vscode/` — VS Code settings and keybindings
- `powershell/Microsoft.PowerShell_profile.ps1` — starter PowerShell profile
- `obsidian/` — vault settings JSONs, CSS snippets, and sanitized plugin `data.json` files (no `workspace*.json`, plugin binaries, themes, API keys, or conflict copies)
- `raycast/` — notes only (`extensions/node_modules` excluded)
- `scoop/scoopfile.json` — exported Scoop buckets and apps (Windows `brew bundle`)
- `bless.HC` — workstation initialization
- `sync.ps1` — copy-based sync script (no admin or Developer Mode required)

## Usage

Export live configs into this repo:

```powershell
.\sync.ps1 -Export
```

Apply repo configs to your machine:

```powershell
.\sync.ps1 -Apply
```

Review `git diff` before committing to ensure no local paths, emails, or project IDs slip in.
