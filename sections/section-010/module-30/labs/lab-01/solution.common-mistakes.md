---
title: Common Mistakes
order: 1
summary: The mistakes that keep a check red in this lab, and how to fix each one.
---

# Common Mistakes

Each mistake below keeps one check red. The fix is one command.

## The manual page does not open

`git help log` needs the manual pages and a pager. In the lab VM, both are installed. If you see `No manual entry for git-log` on another computer, install the manual pages (on Ubuntu, the package `git-man`) or read `git log -h` and the web pages instead.

## You are stuck in the manual page or the log

Manual pages and long logs open in the pager `less`. Press `q` to leave it. Type `/` and a word to search, `n` for the next match and `N` for the one before.

## history.txt or recent.txt is empty

The `>` sign creates the file before the command runs. If `git log` then fails, for example because you were not in the repository, the file stays empty. Move into the repository and run the command again; `>` overwrites the old file.

## recent.txt has the long format

`git log -2` limits the number of commits but keeps the long format. Add `--oneline`: `git log --oneline -2 > recent.txt`.

## You committed the answer files

A new commit changes the history, so `history.txt` no longer matches it. Undo the commit and keep the files with `git reset --soft HEAD~1`, then unstage them with `git restore --staged history.txt oneline-flag.txt recent.txt`. The course on undoing mistakes explains both commands.
