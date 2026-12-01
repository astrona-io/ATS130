# Summary

A version control system records the changes to a set of files over time. It replaces piles of file copies with a history that says what changed, who changed it, when and why, and it lets you get any older version back.

Git stores this history in a repository: a project folder with a hidden `.git` folder that holds the history. Each commit is a full snapshot of every file in the project, with an author, a date and a message. Each commit has an ID, a hash that Git computes from its content, and points back to its parent, the commit before it.

Git is distributed. Every clone of a repository is a complete copy with the full history, so most commands work on your own computer without a network. A remote is another copy of the repository that your repository knows by name, often `origin`, and that you exchange commits with.

Git is a program, and GitHub, GitLab, Bitbucket and Gitea are hosting services. A hosting service keeps a shared copy of a repository and adds a website, accounts and pull requests on top. Only `git clone`, `git fetch`, `git pull` and `git push` talk to a remote.

Key facts to remember:

- Repository: a project folder whose history lives in `.git`.
- Commit: a snapshot of the whole project with an author, a date and a message.
- Remote: another copy of the repository, usually on a server.
- A commit stays on your computer until you push it.

<!-- astrona:playground:destroy -->
