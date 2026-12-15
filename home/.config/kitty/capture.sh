#!/usr/bin/env bash
# Save text from stdin to ~/captures and copy the file path, for handing output to Claude Code.
# Used by kitty maps (last command output / scrollback) and by the zsh `cap` helper.
#   capture.sh LABEL < text
set -euo pipefail
dir="$HOME/captures"
mkdir -p "$dir" && chmod 700 "$dir"
find "$dir" -type f -mtime +14 -delete 2>/dev/null || true   # captures can hold infra details; don't keep them forever

label="${1:-capture}"
file="$dir/$(date +%Y%m%d-%H%M%S)-${label//[^A-Za-z0-9._-]/_}.txt"
# Strip ANSI/OSC escapes and lone carriage returns (progress bars), in case the text still has them
perl -pe 's/\e\[[0-9;:?<=>]*[ -\/]*[@-~]//g; s/\e\][^\a\e]*(?:\a|\e\\)//g; s/\e[()][A-Za-z0-9]//g; s/^.*\r(?!\n|$)//' > "$file"

lines=$(( $(wc -l < "$file") ))   # BSD wc pads with spaces
printf '%s' "$file" | pbcopy
if [ -t 1 ]; then
    echo "→ $file ($lines lines, path copied)"
else
    osascript - "Saved $lines lines" "$file (path copied)" <<'AS'
on run argv
    display notification (item 2 of argv) with title "Capture" subtitle (item 1 of argv)
end run
AS
fi
