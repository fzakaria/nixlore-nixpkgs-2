From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 1.2.0 to 1.3.1
Date: Mon, 12 Jun 2023 12:00:31 +0000
Message-ID: <237341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237341
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 1.2.0 to 1.3.1.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v1.3.1</h2>
<h2>What's Changed</h2>

- [Backport release-v1.3] Exclude headref from selected branches by `@​github-actions` <https://github.com/github-actions> in korthout/backport-action#345 <https://redirect.github.com/korthout/backport-action/pull/345>

**Full Changelog**: https://github.com/korthout/backport-action/compare/v1.3.0...v1.3.1 <https://github.com/korthout/backport-action/compare/v1.3.0...v1.3.1>
<h2>Backport-action v1.3.0</h2>
<h2>What's Changed</h2>

- Use `target_branches` input to select target branches by `@​korthout` <https://github.com/korthout> in korthout/backport-action#340 <https://redirect.github.com/korthout/backport-action/pull/340>

<h2>Other</h2>

- Improve documentation by `@​korthout` <https://github.com/korthout> in korthout/backport-action#331 <https://redirect.github.com/korthout/backport-action/pull/331>
- Update dependencies to latest available

**Full Changelog**: https://github.com/korthout/backport-action/compare/v1.2.0...v1.3.0 <https://github.com/korthout/backport-action/compare/v1.2.0...v1.3.0>
</blockquote>

Commits

- `bf5fdd6` <https://github.com/korthout/backport-action/commit/bf5fdd624b35f95d5b85991a728bd5744e8c6cf2> dist: release 1.3.1
- `d070af3` <https://github.com/korthout/backport-action/commit/d070af36da5f385e310961da885f562f1ceb6b7d> dist: build new artifacts
- `82e468a` <https://github.com/korthout/backport-action/commit/82e468afed7937dc086331367d753dfed4a499f4> Merge pull request #347 <https://redirect.github.com/korthout/backport-action/issues/347> from korthout/backport-346-to-release-v1.3
- `90a022c` <https://github.com/korthout/backport-action/commit/90a022c94198c5d2923d4a9bdfb6c6488752318c> ci: publish artifacts on release branches
- `7ad0341` <https://github.com/korthout/backport-action/commit/7ad03418adde87be34aba54f249bef6bd6726b49> Merge pull request #345 <https://redirect.github.com/korthout/backport-action/issues/345> from korthout/backport-344-to-release-v1.3
- `603de40` <https://github.com/korthout/backport-action/commit/603de4023d56039e8683746d6cccd3f114720021> docs: exclude headref from selected target branches
- `43df180` <https://github.com/korthout/backport-action/commit/43df180f244090bcd1abde7464df80507505727c> feat(backport): exclude headref from found target branches
- `665ab08` <https://github.com/korthout/backport-action/commit/665ab084362b72f2f9fa7fbca798b4cbbb7c4178> refactor: make headref available to find target branches
- `b7ecd63` <https://github.com/korthout/backport-action/commit/b7ecd63ffed487c93c0d1b7b10be5047e9124e49> feat(backport): log determined target branches
- `b9f8a0a` <https://github.com/korthout/backport-action/commit/b9f8a0a03e4697a60b4daa3a4b3bb054bf90c9bd> ci(release): push minor version correctly
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/v1.2.0...v1.3.1>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=1.2.0&new-version=1.3.1)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/237341
base-commit: 21c5f07ca43354e67a72c62f72569bff7e658852
