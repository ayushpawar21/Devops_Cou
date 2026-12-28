# Module 02: Core Workflow

## Learning goals
- Create a repo, stage and commit changes
- Read history and diffs
- Use `.gitignore`

## Commands
```bash
git init                      # create repo
git status                    # what changed?
git add file.txt              # stage a file
git add .                     # stage everything
git add -p                    # stage chunks interactively
git commit -m "Add login page"
git commit -am "msg"          # stage tracked files and commit
git diff                      # working dir vs staging
git diff --staged             # staging vs last commit
git log
git log --oneline --graph --decorate --all
git show <commit>
git rm file.txt
git mv old.txt new.txt
```

## File states
Untracked -> Staged -> Committed -> Modified (cycle).

## .gitignore
```
node_modules/
*.log
.env
bin/
obj/
.vscode/
```
Already-tracked file? `git rm --cached <file>` then commit.

## Good commit messages
- Short summary (50 chars), imperative mood: "Fix null check in payment service"
- Blank line, then optional body explaining why.
- One logical change per commit.
- Optional: Conventional Commits (`feat:`, `fix:`, `docs:`, `chore:`).

## Exercises
1. Create a repo `git-practice`, add `README.md`, commit.
2. Make 3 commits changing different files. View with `git log --oneline`.
3. Add a `.gitignore` and verify a `.log` file is ignored.
4. Use `git add -p` to commit only part of a file's changes.
