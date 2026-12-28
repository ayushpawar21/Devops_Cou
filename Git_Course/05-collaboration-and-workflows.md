# Module 05: Collaboration, Pull Requests and Branching Strategies

## Learning goals
- Contribute using the PR workflow
- Review code effectively
- Choose a branching strategy

## Daily developer flow
```bash
git switch main
git pull
git switch -c feature/JIRA-123-add-search
# work, commit often
git push -u origin feature/JIRA-123-add-search
# open Pull Request, get review, merge, delete branch
```

## Pull Request checklist
- Small and focused (under ~400 lines changed if possible)
- Clear title and description (what, why, how to test)
- Linked ticket
- Build and tests pass
- Self-review the diff before requesting review

## Code review tips
- Review logic, tests, naming, security, not only style.
- Be kind and specific. Ask questions, suggest alternatives.
- Author responds to every comment. Reviewer re-checks.

## Merge options on PR
| Option | Result | Use when |
|--------|--------|----------|
| Merge commit | Keeps all commits + merge commit | Preserve full history |
| Squash and merge | One commit on main | Clean history (common default) |
| Rebase and merge | Linear, commits replayed | Linear history, tidy commits |

## Branching strategies
- **GitHub Flow**: main + short-lived feature branches. Simple, great for CI/CD.
- **Git Flow**: main, develop, feature, release, hotfix. For versioned releases.
- **Trunk-based**: tiny commits to main behind feature flags.

## Branch protection (admin/lead)
Require PR, require approvals, require passing checks, block force-push to main.

## Exercises
1. Pair up: A creates a repo, B forks/clones.
2. B opens a PR, A reviews with 2 comments, B fixes, A approves and squash-merges.
3. Swap roles.
