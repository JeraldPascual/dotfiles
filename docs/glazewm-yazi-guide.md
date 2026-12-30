# GlazeWM + Yazi Newbie Guide (Windows)

A practical cheat sheet for getting comfortable with **GlazeWM** (plus **Zebar**) and **Yazi** without getting trapped in your own desktop.

> **Installed versions:** GlazeWM `3.10.1`, Zebar `3.3.1`, Yazi `26.9.1` (all via Scoop).

---

## Part 1: GlazeWM + Zebar (Tiling Window Manager + Top Bar)

Think of GlazeWM like automatic window snapping on steroids: windows fill the screen side-by-side instead of piling on top of each other. **Zebar** is the top bar that shows which workspace you're on (the default config reserves `60px` at the top for it).

### Panic Buttons (memorize these first)

| Shortcut | What it does |
| --- | --- |
| `Alt + Shift + P` | **Pause/unpause** GlazeWM and its keybindings (use when a game or app fights you) |
| `Alt + Shift + E` | **Exit** GlazeWM completely (also closes Zebar) |
| `Alt + Shift + R` | **Reload** `~/.glzr/glazewm/config.yaml` after editing |
| `Alt + Shift + W` | **Redraw** all windows if one glitches |

### Start & Stop

- Launch **GlazeWM** from the Start Menu (or run `glazewm` in a terminal).
- Your default config already runs `zebar` on startup and kills `zebar.exe` when GlazeWM exits (`Alt + Shift + E`).
- Config lives at: `~/.glzr/glazewm/config.yaml`
- Focused window gets a blue border (`#8dbcff`); unfocused windows are gray (`#a1a1a1`).

### Moving Between Windows & Workspaces

Workspaces `1`–`9` are separate clean desks (like virtual desktops).

| Shortcut | Action |
| --- | --- |
| `Alt + H / J / K / L` (or Arrow keys) | Move focus left / down / up / right |
| `Alt + Shift + H / J / K / L` (or Arrows) | Move the focused window left / down / up / right |
| `Alt + 1` … `Alt + 9` | Jump to workspace `1`–`9` |
| `Alt + Shift + 1` … `Alt + Shift + 9` | Send the current window to workspace `1`–`9` and follow it |
| `Alt + A` / `Alt + S` | Previous / next active workspace |
| `Alt + D` | Jump back to the last workspace you used |
| `Alt + Enter` | Open a terminal (default is `cmd`; see tip below to switch to Windows Terminal) |

### Layout & Window States

| Shortcut | Action |
| --- | --- |
| `Alt + V` | Flip where the *next* window splits (side-by-side ↔ stacked top/bottom) |
| `Alt + F` | Toggle fullscreen |
| `Alt + Shift + Space` | Toggle floating (centered) — great for calculators or popups |
| `Alt + T` | Force a floating window back into tiling |
| `Alt + Space` | Cycle focus across tiling → floating → fullscreen windows |
| `Alt + M` | Minimize focused window |
| `Alt + Shift + Q` | Close focused window |

### Resizing Windows

- **Quick keys:** `Alt + U` (narrower), `Alt + P` (wider), `Alt + O` (taller), `Alt + I` (shorter).
- **Resize mode:** Press `Alt + R`, tap `H / J / K / L` (or arrows) to resize, then press `Esc` or `Enter` to exit resize mode.

### Multi-Monitor

| Shortcut | Action |
| --- | --- |
| `Alt + Shift + A` / `F` | Move current workspace to left / right monitor |
| `Alt + Shift + D` / `S` | Move current workspace to upper / lower monitor |

### Good First Edit in `~/.glzr/glazewm/config.yaml`

By default, `Alt + Enter` launches old `cmd`. To open **Windows Terminal** instead, find `shell-exec cmd` and change it to:

```yaml
- commands: ['shell-exec wt']
  bindings: ['alt+enter']
```

Save the file and hit `Alt + Shift + R` to reload.

### Suggested Starter Routine

1. Put your **browser** on workspace `1` (`Alt + 1`).
2. Put your **editor (VS Code)** on workspace `2` (`Alt + 2`).
3. Put **Windows Terminal + Yazi** on workspace `3` (`Alt + 3`).
4. Put **Obsidian / notes / music** on workspace `4` (`Alt + 4`).
5. Use `Alt + 1/2/3/4` instead of `Alt + Tab` for a day.

---

## Part 2: Yazi (Terminal File Manager)

Yazi runs inside your terminal so you can browse, preview, and manage files with just the keyboard.

### Launch & Quit

```powershell
yazi          # open in the current folder
yazi C:\path  # open in a specific folder
```

| Key | Action |
| --- | --- |
| `q` | Quit Yazi (changes shell directory on exit if wrapper is set up) |
| `Q` | Quit Yazi without changing directory |
| `~` | Open help / keybinding list inside Yazi |
| `Esc` | Cancel current action / clear filter or search |

### Moving Around

Yazi shows three columns: **parent folder** | **current folder** | **preview**.

| Key | Action |
| --- | --- |
| `H / J / K / L` (or Arrow keys) | Parent / down / up / enter folder or open file |
| `g` then `g` | Jump to top of list |
| `G` | Jump to bottom of list |
| `.` | Toggle hidden files (dotfiles!) |
| `Ctrl + U` / `Ctrl + D` | Scroll half page up / down |

### Managing Files

| Key | Action |
| --- | --- |
| `Space` | Select/unselect current item (move to select multiple) |
| `Ctrl + A` | Select all in current folder |
| `a` | Create file (end with `/` to create a folder, e.g. `notes/`) |
| `r` | Rename selected file(s) |
| `y` | Copy (yank) |
| `x` | Cut |
| `p` | Paste |
| `d` | Move to Trash / delete prompt |
| `D` | Permanently delete (skips Trash — careful) |
| `Enter` | Open file with default app |

### Finding Stuff Fast

| Key | Action |
| --- | --- |
| `/` | Find by name in the current folder |
| `n` / `N` | Next / previous match |
| `f` | Filter the current folder live |
| `s` | Search file names recursively (works best with `fd` installed) |
| `S` | Search file contents (works best with `ripgrep` installed) |
| `z` | Jump to a recent directory (uses `zoxide` if installed) |

### Tabs (multiple folders open at once)

| Key | Action |
| --- | --- |
| `t` | New tab |
| `1` – `9` | Switch to tab `1`–`9` |
| `[` / `]` | Previous / next tab |
| `Ctrl + C` | Close current tab |

### Config Location

Yazi works out of the box with zero config. When you want to tweak themes or keybindings later, create TOML files in:

```text
%APPDATA%\yazi\config\
├── yazi.toml     # general behavior & openers
├── keymap.toml   # custom shortcuts
└── theme.toml    # colors & icons
```

### Optional Companion Tools (install later if you want)

Yazi runs fine without these, but adding them via Scoop unlocks richer previews and faster search:

```powershell
scoop install fd ripgrep fzf zoxide jq 7zip ffmpeg
```

- `fd` / `ripgrep`: fast file and text search inside Yazi
- `fzf` / `zoxide`: fuzzy jumping to folders you visit often
- `jq` / `7zip` / `ffmpeg`: JSON, archive, and video/audio thumbnail previews

---

## Troubleshooting

- **GlazeWM feels stuck or broke an app's shortcuts:** Hit `Alt + Shift + P` to pause it, or `Alt + Shift + E` to exit.
- **Zebar didn't show up:** Check `startup_commands` in `~/.glzr/glazewm/config.yaml` has `shell-exec zebar`, or launch **Zebar** manually from the Start Menu.
- **Yazi icons look like boxes:** Switch Windows Terminal to a **Nerd Font** (for example, JetBrainsMono Nerd Font or Cascadia Code Nerd Font).
- **Config edits didn't apply:** For GlazeWM press `Alt + Shift + R`; for Yazi quit (`q`) and re-run `yazi`.
