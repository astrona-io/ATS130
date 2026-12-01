# Manual Pages And Short Help

When you know which command you need but not which option, you look it up. Git gives you two answers to choose from: a long manual page that explains everything, and a short option list that fits on one screen. Both come with Git, so they always match the version you run.

This page opens both, shows how to move around in a manual page, and uses them to find two options you have not met yet.

![Diagram: three kinds of built-in help, the full manual page from git help log, the short option list from git status -h, and the guides listed by git help -g](images/three-kinds-of-help.svg)

## Open a manual page

The `git help` command opens the manual page of the command you name. Move into the repository first, then open the page of `git log`:

```sh
cd ~/bridge
git help log
```

The top of the page looks like this:

```text
GIT-LOG(1)                        Git Manual                        GIT-LOG(1)

NAME
       git-log - Show commit logs

SYNOPSIS
       git log [<options>] [<revision-range>] [[--] <path>...]

DESCRIPTION
       Shows the commit logs.
```

`NAME` says what the command does in one line. `SYNOPSIS` shows how to write it: parts in square brackets, such as `[<options>]`, are optional. `DESCRIPTION` explains the command, and `OPTIONS` further down lists every option.

`git log --help` and `man git-log` open the same page. The name `git-log` with a dash is the name of the page; you still type the command as `git log`.

## Move around in the page

The page opens in a pager, a program that shows long text one screen at a time. On Linux, the pager is usually `less`. These keys are all you need:

| Key | What it does |
| --- | --- |
| Space or `f` | Next screen |
| `b` | Previous screen |
| `/` then a word, then Enter | Search forward for the word |
| `n` / `N` | Next / previous match |
| `q` | Quit the page |

Try a search. You want to see only the commits of one author. Type `/--author` and press Enter. The pager jumps to the option:

```text
       --author=<pattern>, --committer=<pattern>
           Limit the commits output to ones with author/committer header lines
           that match the specified pattern (regular expression). With more
           than one --author=<pattern>, commits whose author matches any of
           the given patterns are chosen (similarly for multiple
           --committer=<pattern>).
```

A pattern is a piece of text to match; any part of the name is enough. Press `q` to leave the page, and use the option:

```sh
git log --author=Kai
```

```text
commit 4c793afadd2c1ff08735db7fde55b4d5bd4b29b1
Author: Kai Okafor <kai@starfleet.example>
Date:   Tue Mar 3 10:30:00 2026 +0000

    Add the crew list
```

Only Kai's commit is left.

## The short help

The full page is long. When you only need to remember the name of an option, `-h` after a command prints a short list straight to the terminal, with one line per option:

```sh
git status -h
```

```text
usage: git status [<options>] [--] [<pathspec>...]

    -v, --[no-]verbose    be verbose
    -s, --[no-]short      show status concisely
    -b, --[no-]branch     show branch information
```

The list goes on; only the first lines are shown here. `--[no-]short` means the option has an opposite, `--no-short`. `-s` and `--short` are two names for the same option. Try it on a changed file. The first command adds a line to `crew.md`:

```sh
echo "- Lena Park, doctor" >> crew.md
git status --short
```

```text
 M crew.md
```

`M` means modified. Undo the change, so the repository is clean again:

```sh
git restore crew.md
```

`git restore` throws away the changes in a file and brings back the last committed version. You learn it in detail in the course on undoing mistakes.

Some commands print only the usage line for `-h`. `git log -h` is one of them, because `git log` accepts the options of several other commands. When `-h` does not show what you need, open the full page.

## Other ways in

`git help` with no name lists the most common commands. `git help -a` lists every command, grouped, starting with the main ones:

```text
See 'git help <command>' to read about a specific subcommand

Main Porcelain Commands
   add                     Add file contents to the index
```

Porcelain is Git's word for the commands people type, as opposed to the internal ones that scripts use. When you mistype a command, Git suggests the closest one:

```sh
git logg
```

```text
git: 'logg' is not a git command. See 'git --help'.

The most similar command is
	log
```

You can now find any option of any command without leaving the terminal: the full page with `git help <command>`, the short list with `<command> -h`. Commands are one half of the manual. The other half explains ideas, and that is the next page.

## Common pitfalls

> [!WARNING]
> - A manual page waits in the pager until you press `q`. It is not frozen.
> - `git log -h` shows only the usage line. Use `git help log` for the options.
> - `git help` needs the manual pages. Some minimal systems do not install them and print `No manual entry`. On Ubuntu, install the package `git-man`.
