#!/usr/bin/env bash
# root script: puts everything back to broken
U="${SUDO_USER:-}"; [ -n "$U" ] || exit 1
H="$(getent passwd "$U" | cut -d: -f6)"
L=/usr/local/libexec/lab
pkill -u "$U" -x yes 2>/dev/null
pkill -u "$U" -f "http.server 8001" 2>/dev/null
chmod -R u+rwx "$H/lab" 2>/dev/null
rm -rf "$H/lab"
LAB_USER="$U" "$L/lab-create"
LAB_USER="$U" "$L/lab-run"
echo "Lab reset. Everything is broken again. Go look around:  cd lab && ls"
