# Module 09: Advanced Topics

## Searching and debugging history
```bash
git log -p file               # history with diffs for a file
git log --author="name" --since="2 weeks ago"
git log -S "functionName"     # when was this string added/removed
git blame -L 10,20 file
git shortlog -sn              # commits per author
```

## git bisect: find the commit that broke things
```bash
git bisect start
git bisect bad                # current is broken
git bisect good v1.0.0        # known good
# test, mark good/bad until found
git bisect reset
```

## Hooks
Scripts in `.git/hooks` run on events (pre-commit, commit-msg, pre-push). Not shared via the repo by default. Use tools such as Husky or pre-commit to share them with the team.

## Submodules and subtrees
```bash
git submodule add <url> libs/lib
git submodule update --init --recursive
```
Use sparingly. They pin another repo at a specific commit.

## Worktrees
Work on two branches at once without stashing.
```bash
git worktree add ../hotfix hotfix/123
git worktree remove ../hotfix
```

## Aliases
```bash
git config --global alias.lg "log --oneline --graph --decorate --all"
git config --global alias.st status
```

## Git LFS
For large binaries (images, models, videos): `git lfs install`, `git lfs track "*.psd"`.

## Large repos
`git clone --depth 1` (shallow), `git sparse-checkout`.

## Exercises
1. Create 20 commits, introduce a bug at commit 12, find it with bisect.
2. Find who last changed a specific line with blame.
3. Add a pre-commit hook that blocks commits containing "TODO_REMOVE".
4. Create a git alias `lg`.
