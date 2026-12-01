# Guided Practice: Set Up Git From Scratch

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`. Git has no settings yet, as on a new computer: there is no `~/.gitconfig` file. Your home folder holds one repository, `scout`, with one file, `notes.md`, staged for the first commit.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/scout
```

## Things to try

1. Run `git --version` and `command -v git` to see that Git is installed.
2. Run `git commit -m "Add the scout notes"` and read the error.
3. Set `user.name` and `user.email` with `--global`, then commit again and check the author with `git log -1`.
4. Set `init.defaultBranch` and `core.editor`, then list your settings with `git config --global --list` and `git config --list --show-origin`.
5. Print the settings file with `cat ~/.gitconfig`.
6. Save a misspelled setting such as `user.nmae`, find it in the list, and remove it with `git config --global --unset user.nmae`.

## Clean up

Each `git config --global` setting can be removed with `--unset`. To start over completely, delete the settings file with `rm ~/.gitconfig`. The playground is removed when you finish the module.
