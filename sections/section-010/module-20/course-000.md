# Install Git And Set It Up

Git is a program, so the first step is to install it. The second step is just as important and often forgotten: tell Git who you are. Git writes a name and an email address into every commit, and it refuses to commit until it knows them.

This module shows how to install Git on Linux, macOS and Windows, how to check that it works, and how to set the four settings every new user needs. You also learn where Git keeps these settings, how to list them and how to change or remove one.

## What you will learn

After this module, you can:

- install Git on Linux, macOS or Windows and check the version with `git --version`;
- set your name and email address with `git config --global user.name` and `user.email`;
- set the name of the first branch with `init.defaultBranch` and the editor Git opens with `core.editor`;
- list your settings with `git config --list`, see which file holds each one, and change or remove a setting.

## How the module is laid out

You start with **Install Git**, which covers the three operating systems and the version check. **Tell Git Who You Are** shows why a commit needs a name and an email address and how to set them. **Defaults And The Settings File** sets the default branch and the editor, and shows how to list, change and remove settings. A graded lab follows the last part.

## Before you start

You need a terminal and the commands `cd` and `ls`. You do not need any Git knowledge beyond the words repository and commit: a repository is a project folder whose history Git records, and a commit is one saved snapshot of that project.

## Your playground

Your playground is a small Ubuntu virtual machine with Git 2.43 installed. Git has no settings yet, as on a new computer. Your home folder holds one new repository, `scout`, with one file, `notes.md`, that is ready to be committed but has no commit yet.

Start your playground now and keep it running while you read:

<!-- astrona:playground -->
