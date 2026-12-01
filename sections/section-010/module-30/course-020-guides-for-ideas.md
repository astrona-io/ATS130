# Guides For Ideas

A manual page answers "what does this option do?". It does not answer "how do these commands fit together?" or "what does this word mean?". For those questions, Git ships a set of guides. They are part of the same manual, so they open the same way.

This page lists the guides and opens the three that help most at the start: the tutorial, the everyday command list and the glossary.

## List the guides

`git help -g` lists the concept guides:

```sh
git help -g
```

```text
The Git concept guides are:
   core-tutorial    A Git core tutorial for developers
   credentials      Providing usernames and passwords to Git
   cvs-migration    Git for CVS users
   diffcore         Tweaking diff output
   everyday         A useful minimum set of commands for Everyday Git
   faq              Frequently asked questions about using Git
   glossary         A Git Glossary
   namespaces       Git namespaces
   remote-helpers   Helper programs to interact with remote repositories
   submodules       Mounting one repository inside another
   tutorial         A tutorial introduction to Git
   tutorial-2       A tutorial introduction to Git: part two
   workflows        An overview of recommended workflows with Git
```

Open a guide with `git help` and its name, just like a command. Each guide's page name starts with `git`, so `git help glossary` opens the page `gitglossary`, and `man gitglossary` opens it too.

## The tutorial

`git help tutorial` is a short walk through a whole first project: create a repository, commit, look at the history, branch, and share with others.

```text
GITTUTORIAL(7)                    Git Manual                    GITTUTORIAL(7)

NAME
       gittutorial - A tutorial introduction to Git
```

Read it once you finish this track. It repeats most of what you learn here in a few pages, which makes it a good check of what you remember. `tutorial-2` continues it and explains how Git stores your data.

## The everyday guide

`git help everyday` lists the small set of commands that most people need, grouped by role. The first group, for someone who works alone, reads:

```text
INDIVIDUAL DEVELOPER (STANDALONE)
       A standalone individual developer does not exchange patches with other
       people, and works alone in a single repository, using the following
       commands.

       •   git-init(1) to create a new repository.

       •   git-log(1) to see what happened.

       •   git-switch(1) and git-branch(1) to switch branches.
```

The list goes on with `add`, `diff`, `status`, `commit`, `restore`, `merge`, `rebase` and `tag`. That is almost exactly the content of this track. When you wonder which command does a job, this guide is a good first place to look.

## The glossary

`git help glossary` defines Git's own words in alphabetical order. Search it like any page: type `/` and the word. Many words in the manual pages, such as "index" or "working tree", are explained there:

```text
       index
           A collection of files with stat information, whose contents are
           stored as objects. The index is a stored version of your working
           tree.
```

The definitions are short and precise, and sometimes dense. When a word in a manual page stops you, look it up here first.

## When to use which

| You want to know | Use |
| --- | --- |
| The options of one command | `git help <command>` |
| The name of an option you half remember | `<command> -h` |
| Which command does a job | `git help everyday` |
| What a Git word means | `git help glossary` |
| How a whole workflow goes | `git help tutorial` |

The same pages are on the Git website, but the ones on your computer always match the version you run.

## Common pitfalls

> [!WARNING]
> - A guide is not a command. `git glossary` fails; use `git help glossary`.
> - The guides are written for every Git user, not only beginners. If a section is too deep, skip it and come back later.
