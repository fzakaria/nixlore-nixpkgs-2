From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 1.2.0 to 1.3.0
Date: Mon, 05 Jun 2023 12:00:45 +0000
Message-ID: <236078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236078
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 1.2.0 to 1.3.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v1.3.0</h2>
<h2>What's Changed</h2>

- Use `target_branches` input to select target branches by `@​korthout` <https://github.com/korthout> in korthout/backport-action#340 <https://redirect.github.com/korthout/backport-action/pull/340>

<h2>Other</h2>

- Improve documentation by `@​korthout` <https://github.com/korthout> in korthout/backport-action#331 <https://redirect.github.com/korthout/backport-action/pull/331>
- Update dependencies to latest available

**Full Changelog**: https://github.com/korthout/backport-action/compare/v1.2.0...v1.3.0 <https://github.com/korthout/backport-action/compare/v1.2.0...v1.3.0>
</blockquote>

Commits

- `b9f8a0a` <https://github.com/korthout/backport-action/commit/b9f8a0a03e4697a60b4daa3a4b3bb054bf90c9bd> ci(release): push minor version correctly
- `ba3356f` <https://github.com/korthout/backport-action/commit/ba3356f29227861bb09d5530848bce59695af8c1> dist: release 1.3.0
- `e319d32` <https://github.com/korthout/backport-action/commit/e319d32006f20ad6b210c9b4f25001d8bfe6fee2> Merge pull request #340 <https://redirect.github.com/korthout/backport-action/issues/340> from korthout/292-target-branches-input
- `254871b` <https://github.com/korthout/backport-action/commit/254871bd3cd4973f1ebdf5d0eef9c9265ca127d3> test: build new version
- `9b43050` <https://github.com/korthout/backport-action/commit/9b430507700497c2e6ae35e93988e9232f6eb552> fix: space-delimit target_branches input
- `feee055` <https://github.com/korthout/backport-action/commit/feee0558178b0df3ea70456471e5d8de400d90d8> feat: disable label_pattern with empty string
- `5798215` <https://github.com/korthout/backport-action/commit/579821569045201b64086c50926ae39495d9ea02> feat: don't match labels if pattern is empty string
- `fce1206` <https://github.com/korthout/backport-action/commit/fce12063e02cfcc04a32a7ff36957ac97d611d1e> test: reword label for readability
- `8ca56d4` <https://github.com/korthout/backport-action/commit/8ca56d4e448f5bc0a7edfc42fbd4ff83ce624ac7> test: verify find target branches
- `080179d` <https://github.com/korthout/backport-action/commit/080179d2a1e8dc90d630523dbc0f8c4a952d4738> refactor: enable testing find target branches
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/v1.2.0...v1.3.0>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=1.2.0&new-version=1.3.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

Dependabot will resolve any conflicts with this PR as long as you don't alter it yourself. You can also trigger a rebase manually by commenting `@dependabot rebase`.

[//]: # (dependabot-automerge-start)
[//]: # (dependabot-automerge-end)

---

Dependabot commands and options
You can trigger Dependabot actions by commenting on this PR:
- `@dependabot rebase` will rebase this PR
- `@dependabot recreate` will recreate this PR, overwriting any edits that have been made to it
- `@dependabot merge` will merge this PR after your CI passes on it
- `@dependabot squash and merge` will squash and merge this PR after your CI passes on it
- `@dependabot cancel merge` will cancel a previously requested merge and block automerging
- `@dependabot reopen` will reopen this PR if it is closed
- `@dependabot close` will close this PR and stop Dependabot recreating it. You can achieve the same result by closing it manually
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/236078
base-commit: a6c64b2c29b11b3a9206918a46a37a1c53cdf1a0
