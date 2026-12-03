#!/usr/bin/env bash
# check-lab.sh - shows which missions are fixed. Run any time with:  bash check-lab.sh
LAB="$HOME/lab"
ok()   { echo "  [x] $1"; }
todo() { echo "  [ ] $1"; }

echo "Mission progress:"

# 1: the note can be read
if cat "$LAB/notes.txt" >/dev/null 2>&1; then ok "Mission 1: the locked note"; else todo "Mission 1: the locked note"; fi

# 2: nothing is hogging the CPU
if pgrep -x yes >/dev/null 2>&1; then todo "Mission 2: the slow machine"; else ok "Mission 2: the slow machine"; fi

# 3: the port is free, or the app itself is answering on it
if pgrep -f "http.server 8001 --directory /tmp" >/dev/null 2>&1; then
  todo "Mission 3: the blocked door"
else
  ok "Mission 3: the blocked door"
fi

# 4: the big file is gone
if [ -e "$LAB/bigdata/old-backup.log" ]; then todo "Mission 4: the space hog"; else ok "Mission 4: the space hog"; fi

echo
echo "Bonus (the maze): show a mentor the secret word to win."
