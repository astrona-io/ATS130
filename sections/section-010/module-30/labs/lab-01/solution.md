# Find A Log Option In The Built-In Help — Solution

You solve this lab by reading the `git log` manual page and running `git log` twice. Keep `astrona submit --watch` running in a second terminal: it grades the lab again and again while you work and records nothing. Each check passes as you finish its task.

## Step 1: look at the starting state

The terminal starts in another folder. Move into the repository and look at the history in the long form:

```sh
cd ~/probe-130-010-03-01
git log
```

Each commit takes five or six lines: the ID, the author, the date and the message. Four commits do not fit well on one screen. If the output fills the screen, Git shows it in the pager `less`; press `q` to leave it.

## Step 2: find the option in the manual page (check `oneline-flag`)

`git help log` opens the full manual page of `git log`. The page is long, so search it: type `/oneline` and press Enter. Press `n` to jump to the next match.

```sh
git help log
```

The match you want is in the list of options:

```text
       --oneline
           This is a shorthand for "--pretty=oneline --abbrev-commit" used
           together.
```

`--pretty=oneline` prints each commit on one line, and `--abbrev-commit` shortens the commit ID. Press `q` to leave the page, then save the option:

```sh
echo --oneline > oneline-flag.txt
```

The short help, `git log -h`, does not help here: it prints only the usage line, because `git log` takes the options of other commands as well. The manual page has them all.

## Step 3: save the whole history (check `history-list`)

Run the option you found. The `>` sign sends the output into a file instead of the screen:

```sh
git log --oneline
git log --oneline > history.txt
```

```text
3e1e495 Add the magnetometer
9b2990c Set the launch date
7d54b55 List the sensors
d6b942d Add the probe plan
```

The newest commit comes first. The IDs are the same in every copy of this lab, because the commits were made with fixed dates.

## Step 4: save the two newest commits (check `recent-list`)

The same manual page tells you how to limit the number of commits. Open it again with `git help log` and search for `/max-count`:

```text
       -<number>, -n <number>, --max-count=<number>
           Limit the number of commits to output.
```

All three forms mean the same. Use the short one together with `--oneline`:

```sh
git log --oneline -2
git log --oneline -2 > recent.txt
```

```text
3e1e495 Add the magnetometer
9b2990c Set the launch date
```

## Step 5: submit

The three files are new and untracked, which is what the lab wants:

```sh
git status --short
```

```text
?? history.txt
?? oneline-flag.txt
?? recent.txt
```

When `astrona submit --watch` shows every check passing, stop it with Ctrl+C and run `astrona submit`. This grades the lab for real, ends the attempt and removes the lab. To clean up the answer files in your own projects, delete them with `rm`.

## Common pitfalls

> [!WARNING]
> - `oneline-flag.txt` holds only the option, `--oneline`, not a whole command.
> - Write the files from inside `~/probe-130-010-03-01`. Run from another folder, `git log` fails with `not a git repository`, and the file stays empty.
> - Do not add the files with `git add`. The checks compare them with the current history, and a new commit changes it.
