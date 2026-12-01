#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-130-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/scout-130-010-02-01
# A new user: no global Git settings at all.
sudo rm -f "$student_home/.gitconfig"
sudo rm -rf "$workspace"
new_repository "$workspace"
student_file "$workspace/notes.md" <<'FILE'
# Scout notes

Check the fuel cells before launch.
FILE
student_git "$workspace" add notes.md
