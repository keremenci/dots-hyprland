# macOS dotfiles

The parts of the Linux setup (Hyprland + ii on `main`) that carry over to macOS.
This branch has its own history; it shares no files with `main`.

## Install

```sh
git clone -b macos <this repo> ~/dots-macos
cd ~/dots-macos
./install.sh --deps   # Homebrew packages, oh-my-zsh + plugins, then symlinks
./install.sh          # symlinks only (safe to rerun; existing files become *.pre-dotfiles)
```

Then:
- Open AeroSpace once and grant it Accessibility access.
- `ente account login --app auth`, then `totp sync`.
- System Settings → Keyboard → "Use F1, F2, etc. keys as standard function keys" for the Option+F1…F5 scratchpads.
- Raycast and Maccy: set their hotkeys in-app (e.g. Option+D for Raycast search, Option+V for Maccy).

## What's here

| Path | Notes |
|---|---|
| `.zshrc`, `.config/zshrc/` | Same loader. Homebrew shellenv added; Arch, ML4W, Qtile and Hyprland bits removed; `macos` oh-my-zsh plugin instead of `archlinux`. |
| `.config/kitty/` | Same keymaps and capture maps (Ctrl+Shift+Y / Ctrl+Shift+Alt+Y). Colours are a snapshot of the ii wallpaper theme (`theme.conf`). Left Option acts as Alt. |
| `.config/kitty/capture.sh`, `cap`, `tfplan` | `pbcopy` and macOS notifications instead of `wl-copy` / `notify-send`. |
| `.local/bin/totp` | Same commands; secrets in the login Keychain (via `security`, never in argv) instead of Secret Service; picker is a macOS list dialog. Option+Shift+O. |
| `.config/aerospace/aerospace.toml` | Hyprland keybinds with Super → Option. Super+Alt binds are Option+Cmd. Scratchpads are named workspaces that toggle back. |
| `.config/nvim`, `.config/ohmyposh`, `.config/fastfetch` | Unchanged. |

## Not ported

- ii bar, sidebars, overview (Quickshell): no equivalent. SketchyBar could be built to match later.
- `vpn.sh` (systemd OpenVPN + sudoers helper): use Tunnelblick or the OpenVPN client; `totp code <entry>` gives the code.
- Wallpaper-driven colours (matugen), GTK/Qt theming, hot corners (macOS has its own), PipeWire fixes.
