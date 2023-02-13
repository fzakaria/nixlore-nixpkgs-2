From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump cachix/install-nix-action from 18 to 19
Date: Mon, 13 Feb 2023 12:09:20 +0000
Message-ID: <216157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216157
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 18 to 19.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>install-nix-action-v19</h2>

- expose github_access_token option and use the default github token by default to prevent rate limiting
- support `--no-daemon` installation

</blockquote>

Commits

- `5c11eae` <https://github.com/cachix/install-nix-action/commit/5c11eae19dba042788936d4f1c9685fdd814ac49> Merge pull request #158 <https://github-redirect.dependabot.com/cachix/install-nix-action/issues/158> from cachix/fix-test
- `846213d` <https://github.com/cachix/install-nix-action/commit/846213dc1f13fb2f1812c8be1d854b79948bde5a> update tests
- `bd6084e` <https://github.com/cachix/install-nix-action/commit/bd6084e16e55fded4460410222ed3c1a7fcd36c1> Merge pull request #156 <https://github-redirect.dependabot.com/cachix/install-nix-action/issues/156> from InternetUnexplorer/update-readme
- `67388ca` <https://github.com/cachix/install-nix-action/commit/67388ca69eb5c94b15ffe79e08548ff5313663ef> Merge pull request #157 <https://github-redirect.dependabot.com/cachix/install-nix-action/issues/157> from zimbatm/default-token
- `a4b8aaf` <https://github.com/cachix/install-nix-action/commit/a4b8aaf5a24260b643f571235829e53e6b3cc920> Fix rate-limits by using github.token by default
- `70980f0` <https://github.com/cachix/install-nix-action/commit/70980f045d23efcfcac6fc398474b5d62ee1e8c7> clarify behavior of github_access_token option
- `25d64bb` <https://github.com/cachix/install-nix-action/commit/25d64bbf11b34ad6443b4169002d4a1b163a4b02> Merge pull request #153 <https://github-redirect.dependabot.com/cachix/install-nix-action/issues/153> from InternetUnexplorer/master
- `b95f682` <https://github.com/cachix/install-nix-action/commit/b95f68250363e6996e0fdafe18cf23c3fc9f873b> fix typo in github_access_token option
- `b15708f` <https://github.com/cachix/install-nix-action/commit/b15708fdde325ea83010e769b2204dd8fd7e8db7> Merge pull request #152 <https://github-redirect.dependabot.com/cachix/install-nix-action/issues/152> from zimbatm/github-access-token
- `c04fcbc` <https://github.com/cachix/install-nix-action/commit/c04fcbc1790b0d7beebb69ed234fc4d8bdcac953> add github_access_token option
- Additional commits viewable in compare view <https://github.com/cachix/install-nix-action/compare/v18...v19>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=18&new-version=19)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/216157
base-commit: e4b2d8235692db9dadcb3a216b15983eac70c373
