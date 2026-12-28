# Git Cheatsheet

## Setup
```
git config --global user.name "Name"
git config --global user.email "email"
```
## Basics
```
git init | git clone <url>
git status | git add . | git commit -m "msg"
git diff | git diff --staged
git log --oneline --graph --all
```
## Branches
```
git switch -c name | git switch name
git merge name | git branch -d name
```
## Remote
```
git remote -v | git fetch | git pull --rebase
git push -u origin name
```
## Undo
```
git restore file | git restore --staged file
git commit --amend
git reset --soft|--mixed|--hard HEAD~1
git revert <sha>
git reflog
```
## Other
```
git stash push -m "x" | git stash pop
git rebase main | git rebase -i HEAD~n
git cherry-pick <sha>
git tag -a v1.0.0 -m "msg"
git blame file | git bisect start
```
