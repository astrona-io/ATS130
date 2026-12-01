# Guided Practice: Look At A Real History

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages and to look around a real repository.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0. You are logged in as the user `student`. Your home folder holds one repository, `bridge`, with two files and three commits:

| Commit | Author | Message |
| --- | --- | --- |
| `650b187` | Nova Reyes | Set the launch window |
| `4c793af` | Kai Okafor | Add the crew list |
| `ae05030` | Nova Reyes | Add the flight plan |

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/bridge
```

## Suggested exercises

1. List the files with `ls -a` and find the `.git` folder that holds the history.
2. Run `git log --oneline` and match each commit ID to the table above.
3. Run `git log` without options and find the author and the date of each commit.
4. Print the first version of the flight plan with `git show ae05030:flight-plan.md`, then compare it with `cat flight-plan.md`.
5. Make a full copy with `cd ~` and `git clone bridge bridge-copy`, check its history and its remote with `git log --oneline` and `git remote -v`, then remove it with `rm -rf ~/bridge-copy`.

Nothing you do here can break a lab. If you want a fresh start, end the playground and start it again.
