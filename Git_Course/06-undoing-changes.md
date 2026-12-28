# Module 06: Undoing Things

## Learning goals
- Pick the right undo command for each situation
- Understand reset --soft/--mixed/--hard
- Know what is safe on shared branches

## Decision table
| Situation | Command |
|-----------|---------|
| Discard unstaged changes in a file | `git restore file` |
| Unstage a file | `git restore --staged file` |
| Fix last commit message or add forgotten file | `git commit --amend` |
| Undo local commits, keep changes staged | `git reset --soft HEAD~1` |
| Undo local commits, keep changes unstaged | `git reset --mixed HEAD~1` |
| Undo local commits and delete changes | `git reset --hard HEAD~1` (dangerous) |
| Undo a pushed/shared commit safely | `git revert <commit>` |
| Remove untracked files | `git clean -fd` (use `-n` first for dry-run) |

## Reset modes
- `--soft`: moves HEAD only.
- `--mixed` (default): moves HEAD, resets staging.
- `--hard`: moves HEAD, resets staging and working dir.

## Golden rule
Never rewrite history (`reset`, `amend`, `rebase`) on commits already pushed to a shared branch. Use `revert`.

## Committed a secret?
Rotate the secret immediately. Removing it from history needs `git filter-repo` or BFG, and a force push. Deleting in a new commit is not enough.

## Exercises
1. Make a bad commit, undo it with each of the three reset modes (recreate between tries).
2. Amend a commit message.
3. Push a bad commit to a branch and undo it with `git revert`.
4. Use `git clean -n` then `git clean -fd`.
