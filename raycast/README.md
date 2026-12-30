# Raycast

`~/.config/raycast` stores installed extension bundles, `node_modules/`, and `node-compile-cache/`, which are intentionally excluded from this repository.

Installed extensions:

- `browser-tabs`

## Settings & bindings export

Raycast on Windows stores live settings and hotkeys in encrypted SQLite databases under `%LOCALAPPDATA%\Raycast\` (`settings_v2.db`, `main.db`), unlocked with a DPAPI key tied to this Windows user account.

Exported `.rayconfig` files (`RAYCFG3`) are encrypted binary archives and are gitignored (`*.rayconfig`). Keep them in private backup storage (for example, Google Drive) rather than this public repo.

On a new Windows PC:

1. Install Raycast and the extensions listed above.
2. Open Raycast → **Import Settings & Data** and select your backed-up `.rayconfig` file.
