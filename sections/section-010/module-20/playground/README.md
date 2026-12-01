# Install Git And Set It Up Playground

Author README for the ungraded playground. The guide is in `docs/overview.md`.

The playground runs one QEMU VM from the `24.04-cks` image of
[qcow2-base-image](https://github.com/astrona-io/qcow2-base-image), which
ships git 2.43.0. The image reference is set once, in `config.yaml`.
`bootstrap/setup.sh` runs inside the VM as the `astrona` user. It removes
student's `~/.gitconfig`, so Git starts with no settings, and creates
`/home/student/scout` with `notes.md` staged and no commits. The first
`git commit` on the module pages then fails with `Author identity unknown`.
The helper functions of `scripts/ci/lab-files/vm-helpers.sh` are inlined,
because astrona copies only this file into the VM.

The learner logs in as `student` with
`astrona ssh astro-ats-130-playground-010-02`. `validate.sh` only checks that
the example repository is in place; the playground grades nothing.

Not run end to end yet: the outputs on the pages were captured with git 2.43.0
in an Ubuntu 24.04 container built the same way.
