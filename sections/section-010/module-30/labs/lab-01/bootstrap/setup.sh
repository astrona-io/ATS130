#!/usr/bin/env bash
# Runs inside the lab VM from /opt/astrona-lab, as the astrona user.
# Builds the starting state of the lab as student.
set -euo pipefail
lab="ats-130-lab-010-03-01"
if [[ "$(cat /etc/astrona-lab 2>/dev/null)" != "$lab" ]]; then
  printf 'Refusing to run outside the lab VM %s\n' "$lab" >&2
  exit 1
fi
lab_directory="$(cd "$(dirname "$0")/.." && pwd)"
source "$lab_directory/bootstrap/helpers.sh"
workspace=/home/student/probe-130-010-03-01
ensure_git_manuals
student_git_identity
sudo rm -rf "$workspace"
new_repository "$workspace"
commit_file "$workspace" probe.md "Nova Reyes" nova@starfleet.example 2026-05-04T08:00:00+00:00 "Add the probe plan" <<'FILE'
# Probe plan

Target: the rings of Saturn
FILE
commit_file "$workspace" sensors.md "Kai Okafor" kai@starfleet.example 2026-05-05T09:10:00+00:00 "List the sensors" <<'FILE'
# Sensors

- camera
- spectrometer
FILE
commit_file "$workspace" probe.md "Kai Okafor" kai@starfleet.example 2026-05-06T13:20:00+00:00 "Set the launch date" <<'FILE'
# Probe plan

Target: the rings of Saturn
Launch: 2026-07-01
FILE
commit_file "$workspace" sensors.md "Nova Reyes" nova@starfleet.example 2026-05-07T15:45:00+00:00 "Add the magnetometer" <<'FILE'
# Sensors

- camera
- spectrometer
- magnetometer
FILE
