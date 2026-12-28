# Module 01: Version Control Basics and Setup

## Learning goals
- Explain what version control is and why teams need it
- Know the difference between Git and GitHub
- Install and configure Git

## Concepts
- **Version control**: tracks changes to files over time, lets you go back and collaborate.
- **Types**: Local, Centralized (SVN), Distributed (Git).
- **Git vs GitHub/GitLab/Azure DevOps**: Git is the tool on your machine. The others are hosting services for remote repositories.
- **Three areas**: Working Directory -> Staging Area (Index) -> Repository (.git).
- **Git stores snapshots**, not diffs. Every commit has a SHA-1 hash ID.

## Install
- Windows: https://git-scm.com/download/win (or `winget install Git.Git`)
- Verify: `git --version`

## First-time configuration
```bash
git config --global user.name "Your Name"
git config --global user.email "you@company.com"
git config --global init.defaultBranch main
git config --global core.editor "code --wait"
git config --global pull.rebase false
git config --list
```
Config levels: `--system`, `--global`, `--local` (local wins).

## SSH key setup (recommended)
```bash
ssh-keygen -t ed25519 -C "you@company.com"
# add ~/.ssh/id_ed25519.pub to GitHub > Settings > SSH keys
ssh -T git@github.com
```

## Exercises
1. Install Git and set your name and email.
2. Generate an SSH key and add it to your GitHub account.
3. Draw the three areas of Git on paper and explain them to a teammate.
