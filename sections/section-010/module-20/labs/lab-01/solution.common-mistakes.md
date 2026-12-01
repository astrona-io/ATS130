---
title: Common Mistakes
order: 2
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is always one or two commands.

## The commit failed with "Author identity unknown"

You ran `git commit` before you set `user.name` and `user.email`. Git made no commit, so nothing needs undoing. Set both values with `--global`, then run the same `git commit` command again.

## The commit has the wrong author

You committed after you set a wrong name or email address. The `first-commit` check needs exactly one commit by `Nova Reyes <nova@starfleet.example>`. Fix the settings first, then replace the commit's author:

```sh
git config --global user.name "Nova Reyes"
git config --global user.email "nova@starfleet.example"
git commit --amend --reset-author --no-edit
```

`--amend` replaces the last commit, `--reset-author` takes the author from the current settings, and `--no-edit` keeps the message.

## The identity is set, but the check stays red

You may have left out `--global`. Check where the value comes from:

```sh
git config --show-origin user.name
```

If the line starts with `file:.git/config`, the name is a local setting of this repository. Remove it with `git config --unset user.name` and set it again with `--global`.

## A misspelled setting name

`git config --global user.nmae "Nova Reyes"` is saved without any error, and Git never reads it. Remove it with `git config --global --unset user.nmae`, set the right name, and write `settings.txt` again.
