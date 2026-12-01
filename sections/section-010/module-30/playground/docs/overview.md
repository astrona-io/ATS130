# Guided Practice: Find Answers In The Git Manual

This is a playground, not a lab. Nothing is graded. Use it to follow the commands on the module pages.

## Starting state

The virtual machine runs Ubuntu 24.04 with Git 2.43.0, its manual pages and the pager `less`. You are logged in as the user `student`, and your Git identity is set. Your home folder holds the repository `bridge` with three commits by Nova Reyes and Kai Okafor.

The terminal starts in another folder, so move into the repository first:

```sh
cd ~/bridge
```

## Things to try

1. Open `git help log`, search for `/--author` and leave with `q`. Then run `git log --author=Kai`.
2. Print the short help of `git status` with `git status -h`, and try `git status --short` after you change a file. Undo the change with `git restore <file>`.
3. Compare `git log -h` with `git help log`.
4. List the guides with `git help -g`, then open `git help everyday` and `git help glossary`. Search the glossary for `/working tree`.
5. Mistype a command, such as `git logg`, and read the suggestion.

## Clean up

The help commands change nothing. If you changed a file in `bridge`, bring it back with `git restore <file>`. The playground is removed when you finish the module.
