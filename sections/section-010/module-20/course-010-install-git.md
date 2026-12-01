# Install Git

Before you can use Git, it must be installed on the computer where your project lives. Many Linux systems and some macOS systems already have it, so the first step is always to check. If Git is missing, you install it with the normal tool of your operating system.

This page shows how to check for Git, how to install it on Linux, macOS and Windows, and how to remove it again.

## Check whether Git is installed

The `git --version` command asks the Git program to print its version. If Git is installed, you get one line. Try it in the terminal of your playground:

```sh
git --version
```

```text
git version 2.43.0
```

Your playground runs Git 2.43.0, the version that Ubuntu 24.04 ships. Every command in this course works with this version. Newer versions add features, but the commands you learn here work the same.

If Git is not installed, the shell prints an error such as `git: command not found` instead. The `command -v` command shows where the shell finds a program, which tells you that Git is really there:

```sh
command -v git
```

```text
/usr/bin/git
```

## Install Git on Linux

On Linux, you install Git with the package manager of your distribution. A package manager is the program that downloads, installs and removes software from your distribution's own servers. Installing software needs administrator rights, so the commands start with `sudo`, which runs one command as the administrator.

On Ubuntu and Debian, first update the package list, then install the `git` package:

```sh
sudo apt update
sudo apt install git
```

On Fedora, the command is `sudo dnf install git`. Your playground already has Git, so you do not need to run these commands there.

To remove Git again on Ubuntu or Debian, run `sudo apt remove git`. Removing the program does not touch your repositories or your settings file; they stay in your folders.

## Install Git on macOS

On macOS, Apple provides Git as part of the Xcode Command Line Tools, a free set of developer tools. Run `git --version` in the Terminal app. If Git is missing, macOS offers to install the tools for you. You can also start the install yourself:

```sh
xcode-select --install
```

Many developers use Homebrew, a package manager for macOS, to get a newer version. With Homebrew installed, the command is `brew install git`, and `brew uninstall git` removes it again.

## Install Git on Windows

On Windows, install Git for Windows. It comes from the official Git website as a normal installer, and it adds Git Bash, a terminal that understands the same commands as this course. With the Windows package manager `winget`, you can install it from PowerShell instead:

```sh
winget install --id Git.Git -e --source winget
```

The installer asks many questions. The default answers are fine for this course. To remove Git for Windows, use "Installed apps" in the Windows settings. After the install, open Git Bash or a new PowerShell window and run `git --version` to check it.

You now know how to check for Git and how to install and remove it on each system. The next question is what Git needs to know about you before you can save your first commit.

## Common pitfalls

> [!WARNING]
> - Open a new terminal after you install Git. A terminal that was already open may not find the new program.
> - `git version` and `git --version` both print the version. `git -v` works too in recent versions, but `--version` works everywhere.
> - Removing Git does not remove your repositories. The history lives in each project's `.git` folder, not in the Git program.
