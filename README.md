# macOS dotfiles

The parts of the Linux setup (Hyprland + ii on `main`) that carry over to macOS.
This branch has its own history; it shares no files with `main`.

## Install

```sh
git clone -b macos <this repo> ~/dots-macos
cd ~/dots-macos
brew trust --formula hashicorp/tap/terraform   # Homebrew blocks third-party taps until trusted
./install.sh --deps   # Homebrew packages, oh-my-zsh + plugins, then symlinks
./install.sh          # symlinks only (safe to rerun; existing files become *.pre-dotfiles)
```

Then:
- `ente account login --app auth`, then `totp sync`.
- VPN: add the profile to Tunnelblick as `work`, set `VPN_TOTP` in `~/.config/ii-work/vpn.env`, then `vpn login`. In Tunnelblick's settings for it, untick "Disconnect when computer goes to sleep", so it can resume without a new code.
- Raycast and Maccy: set their hotkeys in-app (e.g. Option+D for Raycast search, Option+V for Maccy).

## What's here

| Path | Notes |
|---|---|
| `.zshrc`, `.config/zshrc/` | Same loader. Homebrew shellenv added; Arch, ML4W, Qtile and Hyprland bits removed; `macos` oh-my-zsh plugin instead of `archlinux`. |
| `.config/kitty/` | Same keymaps and capture maps (Ctrl+Shift+Y / Ctrl+Shift+Alt+Y). Colours are charcoal and sage green (`theme.conf`), to tell this Mac from the Linux laptop. Left Option acts as Alt. |
| `.config/kitty/capture.sh`, `cap`, `tfplan` | `pbcopy` and macOS notifications instead of `wl-copy` / `notify-send`. |
| `.config/raycast-scripts/new-terminal.sh` | Super+Enter: a new tab if kitty is in front, else a new window. Add the folder in Raycast (Script Commands) and set the hotkey to Option+Enter. |
| `.local/bin/totp` | Same commands; secrets in the login Keychain (via `security`, never in argv) instead of Secret Service; picker is a macOS list dialog, on Ctrl+Shift+Option+O in kitty. |
| `.local/bin/vpn` | Replaces `vpn.sh`: toggles the work VPN through Tunnelblick with the code from `totp`. Also "Toggle VPN" in Raycast. |
| `.config/nvim`, `.config/ohmyposh`, `.config/fastfetch` | Unchanged. |

## Not ported

- Hyprland itself: no tiling window manager. macOS desktops stand in for workspaces and kitty tabs for window groups.
- ii bar, sidebars, overview (Quickshell): no equivalent. SketchyBar could be built to match later.
- Wallpaper-driven colours (matugen), GTK/Qt theming, hot corners (macOS has its own), PipeWire fixes.
