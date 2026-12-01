# Defaults And The Settings File

Your name and email address are enough to commit. Two more settings save you trouble later: the name Git gives the first branch of a new repository, and the text editor Git opens when it needs you to write a message. After that, you need to know how to see all your settings at once, and how to fix one that is wrong.

This page sets `init.defaultBranch` and `core.editor`, lists your settings, shows the file they live in, and removes a setting again.

## The name of the first branch

A branch is a name that points to a line of commits; every repository starts with one. Git 2.43 calls that first branch `master` unless you tell it otherwise. Most new projects and hosting services use `main` today. See what happens when you create a repository before you set anything. The `git init` command creates a new, empty repository in the folder you name:

```sh
cd ~
git init test-default
```

```text
hint: Using 'master' as the name for the initial branch. This default branch name
hint: is subject to change. To configure the initial branch name to use in all
hint: of your new repositories, which will suppress this warning, call:
hint: 
hint: 	git config --global init.defaultBranch <name>
hint: 
hint: Names commonly chosen instead of 'master' are 'main', 'trunk' and
hint: 'development'. The just-created branch can be renamed via this command:
hint: 
hint: 	git branch -m <name>
Initialized empty Git repository in /home/student/test-default/.git/
```

The hint names the setting to use. The test repository was only for this check, so remove it:

```sh
rm -rf ~/test-default
```

Now set the default branch name to `main`:

```sh
git config --global init.defaultBranch main
```

Create the test repository again, and ask `git status` which branch it is on. The `-C` option runs a Git command in another folder without moving there:

```sh
git init test-default
git -C test-default status
```

```text
Initialized empty Git repository in /home/student/test-default/.git/
On branch main

No commits yet

nothing to commit (create/copy files and use "git add" to track)
```

The hint is gone, and the new repository starts on `main`. The setting only affects new repositories; it never renames a branch in a repository that already exists. Remove the test repository again with `rm -rf ~/test-default`.

## The editor Git opens

Some Git commands need you to write text, for example a commit message when you run `git commit` without `-m`. Git then opens a text editor and waits until you save and close it. The `core.editor` setting names that editor. Without it, Git often opens `vi`, which confuses many beginners.

Set it to `nano`, a simple editor that shows its keys at the bottom of the screen:

```sh
git config --global core.editor nano
```

In `nano`, you save with Ctrl+O and Enter, and you close with Ctrl+X. On your own computer, you can name any editor you know, for example `code --wait` for Visual Studio Code. The `--wait` part makes Git wait until you close the file.

## List your settings

The `--list` option prints every setting Git uses. Run it from your home folder, outside any repository, together with `--global` to see only your user settings:

```sh
git config --global --list
```

```text
user.name=Nova Reyes
user.email=nova@starfleet.example
init.defaultbranch=main
core.editor=nano
```

These are the four settings of a first-time setup. Git prints setting names in lower case, so `init.defaultBranch` shows as `init.defaultbranch`. Git does not care about the case of the key: both spellings name the same setting.

## Where the settings live

Git reads settings from three levels. The system level (`--system`) is the file `/etc/gitconfig` and applies to every user of the computer. The global level (`--global`) is the file `.gitconfig` in your home folder and applies to your user. The local level (`--local`) is the file `.git/config` inside one repository and applies only there. When the same setting appears on more than one level, the local value wins over the global one, and the global one wins over the system one.

![Diagram: three stacked levels of Git settings, system in /etc/gitconfig, global in ~/.gitconfig and local in .git/config, where the more specific level wins](images/config-levels.svg)

The `--show-origin` option shows which file each setting comes from. Run it inside the `scout` repository:

```sh
cd ~/scout
git config --list --show-origin
```

```text
file:/home/student/.gitconfig	user.name=Nova Reyes
file:/home/student/.gitconfig	user.email=nova@starfleet.example
file:/home/student/.gitconfig	init.defaultbranch=main
file:/home/student/.gitconfig	core.editor=nano
file:.git/config	core.repositoryformatversion=0
file:.git/config	core.filemode=true
file:.git/config	core.bare=false
file:.git/config	core.logallrefupdates=true
```

Your four settings come from your global file. The last four lines come from the local file of `scout`; `git init` wrote them, and you do not need to change them. The global file is plain text. Print it with `cat`:

```sh
cat ~/.gitconfig
```

```text
[user]
	name = Nova Reyes
	email = nova@starfleet.example
[init]
	defaultBranch = main
[core]
	editor = nano
```

Each `[section]` line starts a section, and each line below it is one key and its value. You could edit this file by hand, but `git config` is safer, because it never breaks the format.

## Fix a wrong setting

Git does not check setting names. A typo is saved without any error, and Git simply never reads it:

```sh
git config --global user.nmae "Nova"
git config --global --list
```

```text
user.name=Nova Reyes
user.email=nova@starfleet.example
user.nmae=Nova
init.defaultbranch=main
core.editor=nano
```

The `--unset` option removes one setting. Remove the typo:

```sh
git config --global --unset user.nmae
```

Run `git config --global --list` again to check that the line is gone. `--unset` works for any setting: `git config --global --unset core.editor` would bring back Git's default editor.

You now have a complete first-time setup: a name, an email address, a default branch and an editor, all in your global settings file. You can list them, see where each comes from and remove one that is wrong.

## Common pitfalls

> [!WARNING]
> - `init.defaultBranch` changes only repositories you create after setting it. An existing repository keeps its branch name.
> - `git config --list` inside a repository also prints the local settings of that repository. Use `--global --list` to see only your user settings.
> - If Git opens an editor you do not know, it is often `vi`. Type `:q!` and press Enter to leave it without saving, then set `core.editor`.
