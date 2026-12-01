# What Is Version Control?

Every project changes over time. You fix a mistake, add a page, remove a line that was wrong. Without a tool, the old versions are gone the moment you save, or they pile up as copies with names such as `plan-old.md` and `plan-final-really.md`.

A version control system is a program that records the changes to a set of files over time. It lets you see what changed, who changed it and when, and it lets you get any older version back. Git is the version control system that almost every software project uses today.

This module explains the ideas behind Git before you type your first Git command in the next modules. You meet the three words that come back on every page: repository, commit and remote.

## What you will learn

After this module, you can:

- explain why a history of snapshots is better than keeping copies of files;
- say what a repository, a commit and a remote are;
- explain the difference between a central version control system and a distributed one such as Git;
- tell Git apart from hosting services such as GitHub, GitLab and Gitea.

## How the module is laid out

You start with **Snapshots, Not File Copies**, which shows what a commit is and how Git stores a history. **Local And Distributed Version Control** explains why every Git user has the full history on their own computer. **Git Is Not GitHub** separates the Git program from the websites that host Git repositories.

This module has no graded lab. A knowledge check at the end tests the ideas, and the next modules turn them into commands.

## Before you start

You need nothing more than a terminal. You do not need to know any Git commands yet; the few commands on these pages only look at a repository and change nothing.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43 installed. Your home folder holds one example repository, `bridge`, with three commits made by two people. You use it to look at a real history while you read.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
