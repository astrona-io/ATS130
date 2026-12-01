# Set Up Git For A New User

You start on a new machine where Git has no settings at all. The repository `~/scout-130-010-02-01` has one file, `notes.md`, staged but not yet committed.

1. Set your global identity: the name `Nova Reyes` and the email address `nova@starfleet.example`.
2. Make every new repository start on a branch named `main`.
3. Commit the staged `notes.md` in `~/scout-130-010-02-01` as the first and only commit of the repository.
4. Save the output of `git config --global --list` to `settings.txt` in `~/scout-130-010-02-01`.

You are done when `astrona submit --watch` shows every check passing. Use global settings, not settings for one repository, and do not commit `settings.txt`.
