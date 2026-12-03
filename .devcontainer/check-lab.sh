#!/usr/bin/env bash
# root script: shows which missions are fixed
U="${SUDO_USER:-}"; [ -n "$U" ] || exit 1
H="$(getent passwd "$U" | cut -d: -f6)"
LAB="$H/lab"
ok()   { echo "  [x] $1"; }
todo() { echo "  [ ] $1"; }

echo "Mission progress:"
if runuser -u "$U" -- cat "$LAB/notes.txt" >/dev/null 2>&1; then ok "Mission 1: the locked note"; else todo "Mission 1: the locked note"; fi
if pgrep -u "$U" -x yes >/dev/null 2>&1; then todo "Mission 2: the slow machine"; else ok "Mission 2: the slow machine"; fi
if pgrep -u "$U" -f "http.server 8001 --directory /tmp" >/dev/null 2>&1; then todo "Mission 3: the blocked door"; else ok "Mission 3: the blocked door"; fi
if [ -e "$LAB/bigdata/old-backup.log" ]; then todo "Mission 4: the space hog"; else ok "Mission 4: the space hog"; fi
echo
echo "Bonus (the maze): show a mentor the secret word to win."
