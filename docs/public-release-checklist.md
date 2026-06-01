# Public Release Checklist

- [ ] Fresh Git repository, no private history.
- [ ] `./tests/run.sh` passes.
- [ ] `./scripts/secret-scan.sh` passes.
- [ ] `gitleaks detect --source . --config .gitleaks.toml --no-git` passes when gitleaks is installed.
- [ ] README, LICENSE, NOTICE, SECURITY, CONTRIBUTING, CHANGELOG exist.
- [ ] Claude pre-publication review completed.
