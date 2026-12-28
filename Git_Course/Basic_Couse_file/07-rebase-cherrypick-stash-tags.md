# Module 07: Rebase, Cherry-pick, Stash and Tags

## Rebase
Replays your commits on top of another base, giving linear history.
```bash
git switch feature/x
git rebase main               # update feature with latest main
git rebase --continue | --abort | --skip
git rebase -i HEAD~4          # interactive: pick, reword, squash, fixup, drop, edit
```
Rule: rebase only your own, unpushed (or personal-branch) commits. After rebasing a pushed branch use `git push --force-with-lease`.

Merge vs rebase: merge preserves true history, rebase gives clean linear history.

## Cherry-pick
Copy a specific commit to the current branch (e.g. hotfix to release).
```bash
git cherry-pick <sha>
git cherry-pick A^..B         # range
```

## Stash
Save uncommitted work temporarily.
```bash
git stash push -m "wip search"
git stash -u                  # include untracked
git stash list
git stash pop                 # apply and remove
git stash apply stash@{1}
git stash drop stash@{0}
```

## Tags
Mark releases.
```bash
git tag v1.0.0                       # lightweight
git tag -a v1.0.0 -m "Release 1.0"   # annotated (preferred)
git push origin v1.0.0
git push origin --tags
git tag -d v1.0.0
```
Use Semantic Versioning: MAJOR.MINOR.PATCH.

## Exercises
1. Make 5 messy commits, squash them into 1 with `rebase -i`.
2. Rebase a feature branch onto an updated main.
3. Cherry-pick one commit from a feature to a `release` branch.
4. Stash work, switch branch, come back and pop.
5. Tag `v1.0.0` and push it.
