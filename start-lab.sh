#!/usr/bin/env bash
# start-lab.sh - sets up the lab. Run once with:  bash start-lab.sh
# Safe: it only creates files in your own ~/lab folder and starts two small background programs.
set -u
LAB="$HOME/lab"

if [ -d "$LAB" ]; then
  echo "The lab already exists. To start fresh, run:  bash reset-lab.sh   and then   bash start-lab.sh"
  exit 1
fi

mkdir -p "$LAB/app/www" "$LAB/bigdata" "$LAB/maze/a/b/c/d"

# Mission 1: a note nobody is allowed to read
echo "You fixed the permissions. Nice work!" > "$LAB/notes.txt"
chmod 000 "$LAB/notes.txt"

# Mission 2: a program that hogs one CPU core
nohup yes > /dev/null 2>&1 &

# Mission 3: a small web app, but something else already uses its port (8001)
echo "app is running" > "$LAB/app/www/index.html"
cat > "$LAB/app/start.sh" <<'INNER'
#!/usr/bin/env bash
cd "$(dirname "$0")/www"
python3 -m http.server 8001
INNER
chmod +x "$LAB/app/start.sh"
nohup python3 -m http.server 8001 --directory /tmp > /dev/null 2>&1 &

# Mission 4: a big useless file (300 MB)
dd if=/dev/zero of="$LAB/bigdata/old-backup.log" bs=1M count=300 status=none

# Bonus: a script that breaks the shell's list of tools, and a hidden treasure
cat > "$LAB/boss-level" <<'INNER'
#!/usr/bin/env bash
PATH=/nonexistent exec /bin/bash --norc
INNER
chmod +x "$LAB/boss-level"
echo "You found the treasure. The secret word is: SYSTEMS" > "$LAB/maze/a/b/c/d/treasure.txt"

sleep 1
echo
echo "Lab ready. Go look around!   (Check your progress any time with:  bash check-lab.sh)"
