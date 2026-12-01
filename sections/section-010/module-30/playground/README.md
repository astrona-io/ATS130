# Get Help From Git Playground

Author README for the ungraded playground. The guide is in `docs/overview.md`.

The playground runs one QEMU VM from the `24.04-cks` image of
[qcow2-base-image](https://github.com/astrona-io/qcow2-base-image), which
ships git 2.43.0. The image reference is set once, in `config.yaml`.
`bootstrap/setup.sh` runs inside the VM as the `astrona` user. It makes sure
the Git manual pages, `man` and `less` work (`ensure_git_manuals`: cloud
images can ship without manual pages; the packages come from the signed
Ubuntu 24.04 archive), sets student's Git identity, and builds the example
repository `/home/student/bridge` from module 1.1 (`650b187`, `4c793af`,
`ae05030`). The helper functions of `scripts/ci/lab-files/vm-helpers.sh` are
inlined, because astrona copies only this file into the VM.

The learner logs in as `student` with
`astrona ssh astro-ats-130-playground-010-03`. `validate.sh` only checks that
the example repository is in place; the playground grades nothing.

Not run end to end yet: the outputs on the pages were captured with git 2.43.0
in an Ubuntu 24.04 container built the same way.
