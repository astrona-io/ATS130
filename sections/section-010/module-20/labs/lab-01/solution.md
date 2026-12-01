# Set Up Git For A New User — Solution

You solve this lab with `git config` and one commit. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

The terminal starts in another folder. Move into the repository, then ask Git for your global settings:

```sh
cd ~/scout-130-010-02-01
git config --global --list
```

```text
fatal: unable to read config file '/home/student/.gitconfig': No such file or directory
```

The error is expected: the global settings file does not exist yet, so Git has no name, no email address and no default branch for you. `git status` shows the file that is waiting for its commit:

```sh
git status
```

```text
On branch main

No commits yet

Changes to be committed:
  (use "git rm --cached <file>..." to unstage)
	new file:   notes.md

```

## Step 2: set your identity (check `user-identity`)

Git writes a name and an email address into every commit. `--global` saves them for your user account, so they apply in every repository. Quote the name, because it contains a space:

```sh
git config --global user.name "Nova Reyes"
git config --global user.email "nova@starfleet.example"
```

Both commands print nothing when they work. Read one back to check it:

```sh
git config --global user.name
```

```text
Nova Reyes
```

## Step 3: set the default branch (check `default-branch`)

`init.defaultBranch` is the name `git init` gives the first branch of a new repository:

```sh
git config --global init.defaultBranch main
```

This setting affects only repositories you create from now on. The `scout` repository already starts on `main`.

## Step 4: make the first commit (check `first-commit`)

Commit the staged file. `-m` gives the commit message on the command line:

```sh
git commit -m "Add the scout notes"
```

```text
[main (root-commit) b639b64] Add the scout notes
 1 file changed, 3 insertions(+)
 create mode 100644 notes.md
```

Your commit ID differs, because it depends on the time. Check the author of the commit:

```sh
git log --format="%h %an <%ae> %s"
```

```text
b639b64 Nova Reyes <nova@starfleet.example> Add the scout notes
```

## Step 5: save your settings list (check `settings-list`)

The `>` sign sends the output of a command into a file instead of the screen. Save the list, then print the file:

```sh
git config --global --list > settings.txt
cat settings.txt
```

```text
user.name=Nova Reyes
user.email=nova@starfleet.example
init.defaultbranch=main
```

Git prints setting names in lower case, so `init.defaultBranch` shows as `init.defaultbranch`. The file is new and untracked; leave it out of the commit:

```sh
git status --short
```

```text
?? settings.txt
```

## Step 6: submit

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab.

To undo a setting at any time, remove it with `git config --global --unset <name>`, for example `git config --global --unset init.defaultBranch`.

## Common pitfalls

> [!WARNING]
> - Without `--global`, `git config user.name "Nova Reyes"` sets the name only for this repository. The `user-identity` check reads the global settings.
> - Without quotes, `git config --global user.name Nova Reyes` saves only `Nova`.
> - If you change a setting after you wrote `settings.txt`, the file no longer matches. Run the `git config --global --list > settings.txt` command again.
