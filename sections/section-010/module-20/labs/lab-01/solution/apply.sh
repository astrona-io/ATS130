#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-130-lab-010-02-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/scout-130-010-02-01
as_student git config --global user.name "Nova Reyes"
as_student git config --global user.email "nova@starfleet.example"
as_student git config --global init.defaultBranch main
student_git "$workspace" commit --quiet -m "Add the scout notes"
as_student sh -c "cd '$workspace' && git config --global --list > settings.txt"
