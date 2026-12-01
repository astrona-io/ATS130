# Local And Distributed Version Control

A history on one computer helps one person. Real projects have many people, and each of them needs the history too. There are two ways to share it: keep it in one central place, or give every person a full copy. Git takes the second way.

This page explains both ways, why Git is called distributed, and what a remote is.

## Three kinds of version control

The oldest kind is local version control. A program on one computer keeps the old versions of files in a database on that same computer. It helps one person, but nobody else can see the history, and a broken disk loses everything.

The next kind is centralised version control. One server holds the only full history. Each person checks out the current files from the server, changes them and sends the changes back. Subversion is a well-known example. Everyone sees the same history, but you need the server for almost every action, and if the server is lost, the history is lost with it.

Git is a distributed version control system. Every person has a full copy of the repository, with the whole history, on their own computer. Most commands, such as `git log` and `git commit`, work only on this local copy. They are fast and they work without a network.

![Diagram: a central server with only files on each computer, compared with Git where every computer has the full history](images/central-and-distributed.svg)

The drawing compares the two models. On the left, only the server holds the history. On the right, each computer holds a full repository, and the server holds one more full copy.

## A full copy on every computer

You can see this in your playground. The `git clone` command makes a full copy of a repository, including every commit. Go to your home folder and copy `bridge` into a new folder called `bridge-copy`:

```sh
cd ~
git clone bridge bridge-copy
```

```text
Cloning into 'bridge-copy'...
done.
```

Move into the copy and list its history:

```sh
cd ~/bridge-copy
git log --oneline
```

```text
650b187 Set the launch window
4c793af Add the crew list
ae05030 Add the flight plan
```

The copy has the same three commits with the same IDs. It is a complete repository on its own: you could delete the original, and the copy would still have the full history.

## Remotes

A remote is another copy of the same repository that your repository knows by a name. You send your commits to a remote and get other people's commits from it. Usually, the remote is a repository on a server.

The copy you just made remembers where it came from. The `git remote -v` command lists the remotes of a repository and their addresses:

```sh
git remote -v
```

```text
origin	/home/student/bridge (fetch)
origin	/home/student/bridge (push)
```

`git clone` names the remote `origin` by default. Here, its address is the folder of the original repository on the same machine. In real projects, the address is a URL on a server, for example `https://` or `ssh://` followed by the server name. The original `bridge` repository has no remotes, so `git remote -v` prints nothing there.

The copy is only practice, so remove it again. The `rm -rf` command deletes a folder and everything in it without asking, so check the name before you press Enter:

```sh
cd ~
rm -rf bridge-copy
```

The original `bridge` repository is not touched by this.

You now know that Git keeps a full history on every computer, and that a remote is another copy of the repository that you exchange commits with. The open question is where those remote copies usually live.

## Common pitfalls

> [!WARNING]
> - "Distributed" does not mean that Git copies your work to other computers by itself. A commit stays on your computer until you send it to a remote.
> - The name `origin` is only a default name for the remote you cloned from. It has no special meaning to Git beyond that.
> - `rm -rf` deletes without asking. Use it only on a folder you are sure you no longer need.
