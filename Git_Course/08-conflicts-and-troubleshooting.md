# Module 08: Conflicts and Troubleshooting

## Merge conflicts
Happen when two branches change the same lines.
```
<<<<<<< HEAD
your version
=======
their version
>>>>>>> feature/x
```
### Steps
1. `git status` to see conflicted files.
2. Edit the file, keep the right code, remove markers.
3. `git add <file>`
4. `git commit` (merge) or `git rebase --continue`.
5. Build and test.

Helpful: `git merge --abort`, `git checkout --ours/--theirs <file>`, VS Code merge editor, `git mergetool`.

Prevent conflicts: pull often, small PRs, communicate on shared files.

## reflog: your safety net
```bash
git reflog
git reset --hard HEAD@{3}     # go back to a previous state
git switch -c rescue <sha>    # recover a deleted branch
```
Reflog is local and entries expire (about 90 days).

## Common problems
| Problem | Fix |
|---------|-----|
| Committed on wrong branch | `git branch new-branch`, then `git reset --hard origin/main` on wrong one |
| Detached HEAD | `git switch -c my-branch` to keep work |
| Push rejected (non-fast-forward) | `git pull --rebase` then push |
| Wrong author on commit | `git commit --amend --reset-author` |
| Large file rejected | Use Git LFS or remove from history |
| Line ending warnings (CRLF) | `git config --global core.autocrlf true` (Windows) |
| Who changed this line? | `git blame file` |

## Exercises
1. Create a conflict on purpose with two branches, resolve it.
2. Resolve a conflict during a rebase.
3. Delete a branch with unmerged work, recover it with reflog.
4. Commit on main by mistake and move the commit to a feature branch.
