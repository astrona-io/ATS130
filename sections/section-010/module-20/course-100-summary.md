# Summary

Git is a program you install with the normal tools of your operating system: a package manager such as `apt` or `dnf` on Linux, the Xcode Command Line Tools or Homebrew on macOS, and the Git for Windows installer or `winget` on Windows. `git --version` checks that it works. Removing the program never removes your repositories, because each history lives in its project's `.git` folder.

Git writes a name and an email address into every commit, and it refuses to commit until both are set. `git config --global user.name` and `git config --global user.email` set them once for your user account. A new value applies only to commits you make later.

Two more settings complete a first-time setup. `init.defaultBranch` names the first branch of every new repository, usually `main`. `core.editor` names the editor Git opens when it needs you to write text, for example `nano`.

Git reads settings from three levels: system (`/etc/gitconfig`), global (`~/.gitconfig`) and local (`.git/config` in one repository). The most specific level wins. `git config --global --list` shows your user settings, `--show-origin` shows which file each setting comes from, and `--unset` removes a setting again. Git saves a misspelled setting name without any error, so check the list after you change it.

Key facts to remember:

- `git config --global <name> "<value>"` sets a value; `git config --global <name>` reads it back.
- Quote values that contain spaces.
- Without `--global`, a setting applies only to the current repository.
- `init.defaultBranch` does not rename branches in existing repositories.

<!-- astrona:playground:destroy -->
