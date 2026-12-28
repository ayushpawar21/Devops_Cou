# Module 10: Best Practices, Security and CI/CD

## Best practices
- Commit small and often, one logical change per commit.
- Write meaningful messages, reference ticket IDs.
- Pull/rebase from main before starting and before opening a PR.
- Never commit directly to protected branches.
- Delete merged branches.
- Do not commit generated files, build output, dependencies, or secrets.
- Never force-push shared branches.

## Security
- Never commit passwords, API keys, tokens, `.env` files, certificates.
- Use environment variables or a vault (Azure Key Vault, AWS Secrets Manager).
- Enable secret scanning (GitHub secret scanning, `gitleaks`, `git-secrets`).
- Use SSH keys or tokens with least privilege, enable 2FA.
- Sign commits (GPG/SSH) where policy requires.
- If a secret leaks: rotate first, clean history second.

## Repo hygiene files
`README.md`, `.gitignore`, `.gitattributes`, `CONTRIBUTING.md`, `CODEOWNERS`, PR template, LICENSE.

## CI/CD basics
- CI runs build, tests and lint on every push/PR (GitHub Actions, Azure Pipelines, GitLab CI, Jenkins).
- CD deploys when changes reach main or a tag.
- Example minimal GitHub Actions workflow `.github/workflows/ci.yml`:
```yaml
name: CI
on:
  pull_request:
  push:
    branches: [main]
jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - run: echo "build and test here"
```
- Require passing CI before merge (branch protection).

## Exercises
1. Add the workflow above to your repo and open a PR to see the check run.
2. Add `CODEOWNERS` and a PR template.
3. Install `gitleaks` and scan your repo.
