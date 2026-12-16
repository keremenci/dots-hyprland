#!/bin/bash
# Super+Enter from Hyprland: a new tab when kitty is in front (joins the group), else a new window.

# @raycast.schemaVersion 1
# @raycast.title New Terminal
# @raycast.mode silent
# @raycast.packageName kitty

kitten=/Applications/kitty.app/Contents/MacOS/kitten
tmp="${TMPDIR:-$(getconf DARWIN_USER_TEMP_DIR)}"

if lsappinfo info -only bundleID "$(lsappinfo front)" | grep -q net.kovidgoyal.kitty; then
    args=(--type=tab --cwd=current)
else
    args=(--type=os-window --cwd="$HOME")
fi

for sock in "${tmp%/}"/kitty-rc-*; do   # one per running kitty; stale sockets just fail
    [ -S "$sock" ] && "$kitten" @ --to "unix:$sock" launch "${args[@]}" >/dev/null 2>&1 && exit 0
done
open -a kitty   # not running yet
