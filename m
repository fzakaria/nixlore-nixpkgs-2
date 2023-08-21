From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump korthout/backport-action from 1.3.1 to 1.4.0
Date: Mon, 21 Aug 2023 12:02:11 +0000
Message-ID: <250534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250534
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [korthout/backport-action](https://github.com/korthout/backport-action) from 1.3.1 to 1.4.0.

Release notes
*Sourced from korthout/backport-action's releases <https://github.com/korthout/backport-action/releases>.*
<blockquote>
<h2>Backport-action v1.4.0</h2>
<h2>What's Changed</h2>

- Use `merge_commits` <https://github.com/korthout/backport-action#merge_commits> input to skip merge commits by `@​korthout` <https://github.com/korthout> in korthout/backport-action#375 <https://redirect.github.com/korthout/backport-action/pull/375> korthout/backport-action#376 <https://redirect.github.com/korthout/backport-action/pull/376> korthout/backport-action#377 <https://redirect.github.com/korthout/backport-action/pull/377>

<h2>Other</h2>

- Update dependencies to latest available

**Full Changelog**: https://github.com/korthout/backport-action/compare/v1.3.0...v1.4.0 <https://github.com/korthout/backport-action/compare/v1.3.0...v1.4.0>
</blockquote>

Commits

- `bd68141` <https://github.com/korthout/backport-action/commit/bd68141f079bd036e45ea8149bc9d174d5a04703> dist: release 1.4.0
- `d3bc03e` <https://github.com/korthout/backport-action/commit/d3bc03e49249ce2d9f6419d395d75e4f3eb1dd4b> dist: build new artifacts
- `5011de9` <https://github.com/korthout/backport-action/commit/5011de915ce987d968cfe2111fa623017092c4b8> Merge pull request #366 <https://redirect.github.com/korthout/backport-action/issues/366> from korthout/dependabot/npm_and_yarn/execa-7.2.0
- `63d2bf4` <https://github.com/korthout/backport-action/commit/63d2bf457545222324d1a72b4b1b487ca4c475b6> build(deps): bump execa from 7.1.1 to 7.2.0
- `15b4541` <https://github.com/korthout/backport-action/commit/15b454110eb8a2d3bef8ec7732eb216c6270f23e> dist: build new artifacts
- `7f34f87` <https://github.com/korthout/backport-action/commit/7f34f876b5ccaf78f1b8750d7dbb96df0f30ecce> Merge pull request #370 <https://redirect.github.com/korthout/backport-action/issues/370> from korthout/dependabot/npm_and_yarn/dedent-1.5.1
- `1958a77` <https://github.com/korthout/backport-action/commit/1958a77d5a50d25ec2dade8a585f554644b7ff0a> dist: build new artifacts
- `6de6a10` <https://github.com/korthout/backport-action/commit/6de6a10bf0f98900e3be8f429bca16396974d261> Merge pull request #377 <https://redirect.github.com/korthout/backport-action/issues/377> from korthout/revert-376-revert-375-skipMergeCommits
- `8ffa5c7` <https://github.com/korthout/backport-action/commit/8ffa5c7fbc8b0627b7111d683dd798af73696afe> fix: check length of merge commit array
- `483eb25` <https://github.com/korthout/backport-action/commit/483eb25776f965436d59fd42a1590a9e087021ab> fix: remove typo from error message
- Additional commits viewable in compare view <https://github.com/korthout/backport-action/compare/v1.3.1...v1.4.0>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=korthout/backport-action&package-manager=github_actions&previous-version=1.3.1&new-version=1.4.0)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

You can trigger a rebase of this PR by commenting `@dependabot rebase`.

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
- `@dependabot show <dependency name> ignore conditions` will show all of the ignore conditions of the specified dependency
- `@dependabot ignore this major version` will close this PR and stop Dependabot creating any more for this major version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this minor version` will close this PR and stop Dependabot creating any more for this minor version (unless you reopen the PR or upgrade to it yourself)
- `@dependabot ignore this dependency` will close this PR and stop Dependabot creating any more for this dependency (unless you reopen the PR or upgrade to it yourself)

> **Note**
> Automatic rebases have been disabled on this pull request as it has been open for over 30 days.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250534
base-commit: 3eb1a985b2317be75e46305c1c6a2ac5de4e0160
