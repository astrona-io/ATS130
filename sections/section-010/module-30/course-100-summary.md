# Summary

Git ships its whole manual with the program, so the help always matches the version you run. `git help <command>` opens the full manual page of a command; `git <command> --help` and `man git-<command>` open the same page. The page shows `NAME`, `SYNOPSIS`, `DESCRIPTION` and `OPTIONS`, and opens in the pager `less`: Space moves on, `/` searches, `n` jumps to the next match and `q` quits.

`<command> -h` prints a short option list straight to the terminal. It is the quickest way to remember the name of an option. Some commands, such as `git log`, print only the usage line, and then the full page is the place to look.

`git help -g` lists the concept guides. `git help tutorial` walks through a first project, `git help everyday` lists the commands most people need, and `git help glossary` defines Git's own words. `git help -a` lists every command, and a mistyped command gets a suggestion for the closest one.

Key facts to remember:

- Press `q` to leave a manual page or a long log.
- `git help <guide>` opens a guide; the guide's page name starts with `git`, such as `gitglossary`.
- `git log --author=<name>` shows only one author's commits; `git status --short` shows one line per changed file.

<!-- astrona:playground:destroy -->
