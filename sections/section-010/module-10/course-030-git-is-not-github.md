# Git Is Not GitHub

Many beginners think Git and GitHub are the same thing. They are not. Git is a program that runs on your computer. GitHub is a website that stores Git repositories for you and adds tools around them. Knowing the difference helps you understand which commands need a network and which do not.

This page explains what a hosting service adds to Git, and which parts of your work belong to Git itself.

## Git is a program

Git is free, open-source software. You install it on your computer, and it works without any account or website. Everything you have seen so far, the `.git` folder, commits and `git log`, is Git alone.

Your playground shows this. It has no connection to any website, and the `bridge` repository has no remote. Check the version of the Git program that runs there:

```sh
git --version
```

```text
git version 2.43.0
```

## Hosting services

A Git hosting service is a server, usually with a website, that stores Git repositories so that a team can share them. Well-known services are GitHub, GitLab, Bitbucket and Gitea. Gitea is a small hosting service that you can run on your own server.

A hosting service does two jobs. First, it keeps a copy of your repository that every team member can reach, so it acts as a remote for everybody. Second, it adds features that are not part of Git, such as a web page for each repository, user accounts and permissions, issue lists, and pull requests. A pull request (GitLab calls it a merge request) is a web page where you ask the team to review your commits and add them to the main line of the project.

![Diagram: Git on two computers exchanging commits with a hosting service that adds a website, accounts and pull requests](images/git-and-hosting.svg)

The drawing shows two people who each run Git on their own computer. They send commits to and get commits from the same repository on a hosting service. The extra features live only on the hosting service.

## What belongs where

The difference matters when something goes wrong. If a commit is missing on the website, the question is whether you sent it there: making a commit only changes your local repository. If you lose your network, you can still commit, read the history and create branches, because those are Git commands that work on your local copy.

These commands talk to a remote: `git clone`, `git fetch`, `git pull` and `git push`. Almost every other command works only on your computer.

Your account on a hosting service is also not your Git identity. Git writes the name and email address from its own settings into each commit. A hosting service may show your commits under your account when the email address matches, but Git itself knows nothing about the account.

You now know that Git is the version control program, and a hosting service is a place where many people share one repository. With these ideas in place, you are ready to install Git and give it your name.

## Common pitfalls

> [!WARNING]
> - You do not need a GitHub or GitLab account to use Git. You need one only to share a repository through that service.
> - A pull request is a feature of the hosting service, not a Git command. Git has no command that opens a pull request.
> - Committing does not upload anything. Only `git push` sends your commits to a remote.
