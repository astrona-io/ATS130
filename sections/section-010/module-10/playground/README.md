# What Is Version Control? Playground

Author README for the ungraded playground. The guide is in `docs/overview.md`.

The playground runs one QEMU VM from the `24.04-cks` image of
[qcow2-base-image](https://github.com/astrona-io/qcow2-base-image), which
ships git 2.43.0. The image reference is set once, in `config.yaml`.
`bootstrap/setup.sh` runs inside the VM as the `astrona` user. It builds the
example repository `/home/student/bridge` as `student`: three commits with
fixed authors and dates, so the commit IDs match the module pages
(`650b187`, `4c793af`, `ae05030`). It fails the start when the newest commit
is not `650b187`. The helper functions of `scripts/ci/lab-files/vm-helpers.sh`
are inlined, because astrona copies only this file into the VM.

The learner logs in as `student` with
`astrona ssh astro-ats-130-playground-010-01`. `validate.sh` only checks that
the example repository is in place; the playground grades nothing.

Not run end to end yet: the outputs on the pages were captured with git 2.43.0
in an Ubuntu 24.04 container built the same way.
