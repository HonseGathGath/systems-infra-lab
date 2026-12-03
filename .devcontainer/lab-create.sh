#!/usr/bin/env bash
# root script: creates the lab files in the user's ~/lab (does nothing if it already exists)
set -u
U="${LAB_USER:-${SUDO_USER:-}}"; [ -n "$U" ] || exit 1
H="$(getent passwd "$U" | cut -d: -f6)"
LAB="$H/lab"
[ -d "$LAB" ] && exit 0

mkdir -p "$LAB/app/www" "$LAB/bigdata" "$LAB/maze/a/b/c/d"

echo "You fixed the permissions. Nice work!" > "$LAB/notes.txt"

echo "app is running" > "$LAB/app/www/index.html"
cat > "$LAB/app/start.sh" <<'INNER'
#!/usr/bin/env bash
cd "$(dirname "$0")/www"
python3 -m http.server 8001
INNER
chmod +x "$LAB/app/start.sh"

dd if=/dev/zero of="$LAB/bigdata/old-backup.log" bs=1M count=300 status=none

cat > "$LAB/boss-level" <<'INNER'
#!/usr/bin/env bash
PATH=/nonexistent exec /bin/bash --norc
INNER
chmod +x "$LAB/boss-level"
echo "You found the treasure. The secret word is: SAMBOUSA" > "$LAB/maze/a/b/c/d/treasure.txt"

chown -R "$U":"$(id -gn "$U")" "$LAB"
chmod 000 "$LAB/notes.txt"
