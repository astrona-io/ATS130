# Tell Git Who You Are

Every commit records who made it. Git takes that name and email address from its settings, and on a new computer those settings are empty. Git does not guess: it stops and asks you to set them.

This page shows the error you get without an identity, how to set your name and email address with `git config`, and how to change them later.

## A commit without an identity

Your playground has a new repository, `scout`, with one file that is ready to be committed. Move into it:

```sh
cd ~/scout
```

The `git commit` command saves a new commit, and `-m` gives the commit message on the command line. Try to make the first commit:

```sh
git commit -m "Add the scout notes"
```

```text
Author identity unknown

*** Please tell me who you are.

Run

  git config --global user.email "you@example.com"
  git config --global user.name "Your Name"

to set your account's default identity.
Omit --global to set the identity only in this repository.

fatal: unable to auto-detect email address (got 'student@<machine>.(none)')
```

In the last line, `<machine>` stands for the name of your virtual machine, so that part differs on your screen. Git refused the commit and made nothing. The message also tells you the fix: two `git config` commands.

## Set your name and email address

The `git config` command reads and writes Git settings. A setting has a name made of a section and a key, such as `user.name`. The `--global` option writes the setting for your user account, so it applies to every repository you work in.

Set your name. Put it in quotes, because it contains a space:

```sh
git config --global user.name "Nova Reyes"
```

The command prints nothing when it works. Now set your email address:

```sh
git config --global user.email "nova@starfleet.example"
```

In the playground, use these example values. On your own computer, use your real name and the email address you want other people to see in the history. If you use a hosting service, use the email address of your account there, so the service can link your commits to it.

To read one setting back, give only its name:

```sh
git config --global user.name
```

```text
Nova Reyes
```

## The commit works now

Run the same commit command again:

```sh
git commit -m "Add the scout notes"
```

```text
[main (root-commit) 5b3410a] Add the scout notes
 1 file changed, 3 insertions(+)
 create mode 100644 notes.md
```

Your commit ID is different from `5b3410a`, because the ID depends on the time of the commit. `root-commit` means this is the first commit of the repository. Check the author with `git log -1`, which shows the newest commit:

```sh
git log -1
```

```text
commit 5b3410aae56b915a368392cfff3a99ebbeade6ac
Author: Nova Reyes <nova@starfleet.example>
Date:   Tue Dec 1 11:31:33 2026 +0000

    Add the scout notes
```

The `Author` line holds exactly the name and email address you set. Your ID and date differ.

## Change your identity

To change a setting, run the same command with the new value. Git replaces the old value:

```sh
git config --global user.name "Nova R."
git config --global user.name
```

```text
Nova R.
```

Set it back to the full name, so the next pages match:

```sh
git config --global user.name "Nova Reyes"
```

A new value changes only the commits you make from now on. Commits you already made keep the name they were made with, because a commit never changes after it is saved.

You now know that Git needs `user.name` and `user.email` before it commits, and how to set, read and change them. Git has two more settings that every new user should set, and a settings file you can look at.

## Common pitfalls

> [!WARNING]
> - Without `--global`, `git config user.name "..."` sets the name only for the repository you are in. Run it outside a repository and Git prints `fatal: not in a git directory`.
> - Quote values that contain spaces. Without quotes, `git config --global user.name Nova Reyes` reads `Reyes` as an extra argument and saves only `Nova`, with no error.
> - A typo in the setting name, such as `user.nmae`, is saved without any error. Git simply never reads it.
