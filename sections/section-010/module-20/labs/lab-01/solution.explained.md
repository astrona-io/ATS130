---
title: Why Each Step Works
order: 1
summary: What each command in the solution changes, and where Git stores it.
---

# Why Each Step Works

This page explains what each command of the solution changes. Read it after you finished the lab, or when a check stays red and you want to know why.

## Where the settings go

`git config --global` writes to one plain-text file in your home folder, `~/.gitconfig`. Before the lab, that file does not exist, so `git config --global --list` fails with `unable to read config file`. The first `git config --global` command creates it. After the solution, the file reads:

```text
[user]
	name = Nova Reyes
	email = nova@starfleet.example
[init]
	defaultBranch = main
```

The checks `user-identity` and `default-branch` read this file through `git config --global --get`. A setting saved without `--global` goes to `.git/config` inside the repository instead, so these checks do not see it.

## Why the commit needs the identity first

`git commit` copies `user.name` and `user.email` into the commit as its author. Without them, Git stops with `Author identity unknown` and makes no commit. That is why the solution sets the identity before it commits. The `first-commit` check reads the author of the one commit and compares it with `Nova Reyes <nova@starfleet.example>`.

A commit never changes after it is saved. If you commit with a wrong name and fix the setting afterwards, the commit keeps the wrong name. You learn how to fix the last commit in the course on undoing mistakes.

## Why settings.txt must match

`git config --global --list > settings.txt` writes the list at the moment you run it. The `settings-list` check runs the same command again and compares the result with the file. If you add or change a setting later, write the file again.
