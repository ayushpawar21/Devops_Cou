# Module 03: Branching and Merging

## Learning goals
- Understand branches and HEAD
- Create, switch, merge and delete branches
- Know fast-forward vs 3-way merge

## Concepts
A branch is a movable pointer to a commit. `HEAD` points to the branch you are on.

## Commands
```bash
git branch                    # list
git branch feature/login      # create
git switch feature/login      # switch
git switch -c feature/login   # create and switch
git branch -d feature/login   # delete (merged)
git branch -D feature/login   # force delete
git branch -m new-name        # rename
```

## Merging
```bash
git switch main
git merge feature/login
```
- **Fast-forward**: main has no new commits, pointer just moves.
- **3-way merge**: both diverged, Git creates a merge commit.
- `git merge --no-ff feature` forces a merge commit.
- `git merge --squash feature` combines all commits into one staged change.
- `git merge --abort` cancels a merge in progress.

## Branch naming
`feature/<ticket>-short-name`, `bugfix/...`, `hotfix/...`, `release/...`

## Exercises
1. Create `feature/a` and `feature/b`, commit on each, merge both to main.
2. Produce one fast-forward merge and one 3-way merge. Compare with `git log --graph --oneline`.
3. Delete merged branches.
