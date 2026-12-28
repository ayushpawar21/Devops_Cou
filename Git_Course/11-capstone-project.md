# Module 11: Capstone Project

Team of 3 developers (A, B, C), one shared repo `team-capstone`.

## Tasks
1. A creates the repo with README, `.gitignore`, and branch protection on `main` (PR + 1 approval).
2. B and C clone via SSH.
3. Each developer creates a feature branch and adds a different feature (for example, three small functions or pages) with at least 3 commits each.
4. All three also edit the same line of `README.md` so a conflict occurs.
5. Open PRs. Each PR is reviewed by another team member with at least 2 comments.
6. Resolve the conflicts (one via merge, one via rebase).
7. Squash-merge all PRs.
8. Introduce a bug in a hotfix scenario: revert the faulty merge using `git revert`.
9. Cherry-pick one fix to a `release/1.0` branch.
10. Tag `v1.0.0` and create a GitHub Release.
11. Add a basic CI workflow that must pass before merge.

## Evaluation checklist
- [ ] Clean, meaningful commit messages
- [ ] Small focused PRs with descriptions
- [ ] Conflicts resolved correctly
- [ ] No force-push to main
- [ ] History is readable (`git log --graph --oneline`)
- [ ] Tag and release created
- [ ] CI passing
