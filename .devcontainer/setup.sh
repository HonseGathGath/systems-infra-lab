#!/usr/bin/env bash
# Runs once as root when the codespace is created. Called as: sudo bash .devcontainer/setup.sh
set -u
D="$(cd "$(dirname "$0")" && pwd)"
ROOT="$(dirname "$D")"
U="${SUDO_USER:-vscode}"
L=/usr/local/libexec/lab

# tools the lab needs (usually already there)
if ! command -v python3 >/dev/null 2>&1 || ! command -v pgrep >/dev/null 2>&1 || ! command -v runuser >/dev/null 2>&1; then
  apt-get update -qq && apt-get install -y -qq python3 procps util-linux
fi

# the real scripts: owned by root, nobody else can read them
mkdir -p "$L"
chown root:root "$L"; chmod 711 "$L"
for f in lab-create lab-run check-lab reset-lab; do
  install -m 700 -o root -g root "$D/$f.sh" "$L/$f"
done

# commands the user types (they only call the root scripts)
for c in check-lab reset-lab; do
  printf '#!/bin/sh\nexec sudo -n %s/%s\n' "$L" "$c" > "/usr/local/bin/$c"
  chmod 755 "/usr/local/bin/$c"
done

# build the lab and start the background programs
LAB_USER="$U" "$L/lab-create"
LAB_USER="$U" "$L/lab-run"

# greeting for every new terminal
H="$(getent passwd "$U" | cut -d: -f6)"
if ! grep -q "systems-lab-greeting" "$H/.bashrc" 2>/dev/null; then
  cat >> "$H/.bashrc" <<'INNER'
# systems-lab-greeting
echo "Lab ready.  Start with:  cd lab && ls      Check progress:  check-lab      Start over:  reset-lab"
INNER
  chown "$U" "$H/.bashrc"
fi

# take away general sudo: the user may only run the three lab commands
for f in /etc/sudoers.d/*; do
  [ -f "$f" ] && grep -qw "$U" "$f" && rm -f "$f"
done
gpasswd -d "$U" sudo >/dev/null 2>&1
printf '%s ALL=(root) NOPASSWD: %s/lab-run, %s/check-lab, %s/reset-lab\n' "$U" "$L" "$L" "$L" > /etc/sudoers.d/zz-lab
chmod 440 /etc/sudoers.d/zz-lab

# remove the scripts and the git history from the workspace
rm -rf "$ROOT/.git"
find "$D" -type f ! -name devcontainer.json -delete
