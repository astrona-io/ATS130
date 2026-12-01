#!/usr/bin/env bash
# The reference solution. Runs inside the lab VM from /opt/astrona-lab, as
# the astrona user; every command the learner types runs as student.
set -euo pipefail
lab="ats-130-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/probe-130-010-03-01
as_student sh -c "cd '$workspace' && printf '%s\n' --oneline > oneline-flag.txt"
as_student sh -c "cd '$workspace' && git log --oneline > history.txt"
as_student sh -c "cd '$workspace' && git log --oneline -2 > recent.txt"
