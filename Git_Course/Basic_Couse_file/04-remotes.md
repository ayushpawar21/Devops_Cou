# Module 04: Remote Repositories

## Learning goals
- Connect local repo to a remote
- Clone, fetch, pull, push
- Understand upstream tracking

## Commands
```bash
git clone git@github.com:org/repo.git
git remote -v
git remote add origin <url>
git remote set-url origin <new-url>

git fetch origin              # download, do not merge
git pull                      # fetch + merge
git pull --rebase             # fetch + rebase
git push -u origin main       # first push, set upstream
git push
git push origin --delete feature/old
git branch -vv                # see tracking branches
git fetch --prune             # remove deleted remote branches locally
```

## Key idea
`origin/main` is your local copy of the remote branch. It only updates on fetch/pull/push.

## fetch vs pull
- `fetch` is safe, lets you inspect first (`git log main..origin/main`).
- `pull` = fetch + merge (or rebase).

## Push rejected?
Remote has commits you do not have. Run `git pull --rebase`, resolve, push again.
Avoid `git push --force`. If you must, use `git push --force-with-lease`.

## Fork vs clone
Fork = your own server-side copy of someone's repo (open source / external contribution). Add the original as `upstream`.

## Exercises
1. Create an empty repo on GitHub, push your practice repo to it.
2. Clone it to a second folder, commit there, push, then pull in the first folder.
3. Make both folders edit the same file differently, observe the push rejection.
