#!/usr/bin/env bash
# root script: starts the two background programs as the user. Safe to run again.
U="${LAB_USER:-${SUDO_USER:-}}"; [ -n "$U" ] || exit 1
H="$(getent passwd "$U" | cut -d: -f6)"
[ -d "$H/lab" ] || exit 0
pgrep -u "$U" -x yes >/dev/null 2>&1 || runuser -u "$U" -- setsid nohup yes > /dev/null 2>&1 < /dev/null &
pgrep -u "$U" -f "http.server 8001" >/dev/null 2>&1 || runuser -u "$U" -- setsid nohup python3 -m http.server 8001 --directory /tmp > /dev/null 2>&1 < /dev/null &
sleep 1
exit 0
