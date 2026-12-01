# Snapshots, Not File Copies

Most people start with their own kind of version control: they copy a file before they change it. After a few weeks, the folder holds `flight-plan.md`, `flight-plan-old.md`, `flight-plan-v2.md` and `flight-plan-final.md`. Nobody knows which copy is the right one, what changed between two copies, or who changed it.

This page shows how Git solves this with a history of snapshots, and introduces the two words you need first: repository and commit.

## The problem with copies

File copies have three weak points. First, a copy does not say what changed or why. Second, a copy does not say who made it. Third, a project has many files, and copying them one by one never gives you the state of the whole project at one moment.

A version control system fixes all three. It saves the state of every file in the project at once, and it adds a note with the author, the date and a short message that says why the change was made.

## Repositories and commits

A repository is a project folder whose history Git records. Git keeps the history in a hidden folder named `.git` inside the project folder. Your own files sit next to it.

Open the terminal of your playground and move into the example repository. The `cd` command (change directory) moves you into a folder:

```sh
cd ~/bridge
```

Now list everything in the folder. The `-a` option of `ls` also shows hidden files, whose names start with a dot:

```sh
ls -a
```

```text
.  ..  .git  crew.md  flight-plan.md
```

The project has two files, `crew.md` and `flight-plan.md`. The `.git` folder is the repository's database: it holds every saved version of the files and all the notes about them. You never edit it by hand. Git commands read and write it for you.

A commit is one saved snapshot of the whole project. A snapshot is the full state of every file at the moment of the commit, not only the lines that changed. Each commit also stores the author's name and email address, a date and a commit message that explains the change.

## Read a real history

The `git log` command lists the commits of a repository, newest first. The `--oneline` option prints one short line per commit:

```sh
git log --oneline
```

```text
650b187 Set the launch window
4c793af Add the crew list
ae05030 Add the flight plan
```

Each line starts with a commit ID, then the commit message. A commit ID is a long hexadecimal number (a hash) that Git computes from the content of the commit. The short form shows only its first seven characters. Because Git computes the ID from the content, two different commits never share an ID.

Run `git log` without options to see the full entry of the newest commit. The `-1` option limits the list to one commit:

```sh
git log -1
```

```text
commit 650b18726439980fe44d694f16748106c087d327
Author: Nova Reyes <nova@starfleet.example>
Date:   Wed Mar 4 14:15:00 2026 +0000

    Set the launch window
```

This one entry answers all three questions that file copies could not: what changed (the message), who changed it (Nova Reyes) and when (4 March 2026).

![Diagram: three commits, each a full snapshot of both files, linked newest to oldest](images/snapshots.svg)

The drawing shows the three commits of `bridge`. Each commit holds a full snapshot of the project, and each one points back to the commit before it, its parent. This chain of commits is the history of the repository.

## Old versions stay available

A snapshot is only useful if you can get it back. The `git show` command prints a file as it was in an older commit. `HEAD~1` means "one commit before the newest one", and the part after the colon is the file name:

```sh
git show HEAD~1:flight-plan.md
```

```text
# Flight plan

Destination: Europa
```

This is the flight plan before Nova added the launch window. The command only prints the old version; it does not change your files. Run `cat flight-plan.md` to see that the file in the folder still has the launch window.

You now know that a repository is a project folder with a `.git` database, and that a commit is a full snapshot with an author, a date and a message. The open question is where this history lives when several people work on the same project.

## Common pitfalls

> [!WARNING]
> - Do not delete or edit the `.git` folder. Deleting it deletes the whole history; your files stay, but every older version is gone.
> - A commit is a snapshot of the whole project, not a list of changed lines. Git shows changes by comparing two snapshots.
> - Copying a folder that has a `.git` folder inside also copies the history. Copying only the files does not.
