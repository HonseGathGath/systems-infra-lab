#!/usr/bin/env bash
# reset-lab.sh - removes everything start-lab.sh created. Run with:  bash reset-lab.sh
pkill -x yes 2>/dev/null
pkill -f "http.server 8001" 2>/dev/null
chmod -R u+rwx "$HOME/lab" 2>/dev/null
rm -rf "$HOME/lab"
echo "Lab reset. Run  bash start-lab.sh  to start again."
