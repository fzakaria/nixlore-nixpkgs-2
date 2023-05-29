From: "dependabot" <dependabot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build(deps): bump cachix/install-nix-action from 20 to 21
Date: Mon, 29 May 2023 11:59:43 +0000
Message-ID: <234791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234791
X-GitHub-Login: dependabot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumps [cachix/install-nix-action](https://github.com/cachix/install-nix-action) from 20 to 21.

Release notes
*Sourced from cachix/install-nix-action's releases <https://github.com/cachix/install-nix-action/releases>.*
<blockquote>
<h2>install-nix-action-v21</h2>

- pin Nix to 2.15.1 (recent releases broke too many things)
- fix the action to work on custom containers

</blockquote>

Commits

- `4b933aa` <https://github.com/cachix/install-nix-action/commit/4b933aa7ebcc94a6174cf1364864e957b4910265> Nix: 2.15.1
- `3580693` <https://github.com/cachix/install-nix-action/commit/35806937f12c927d9c7223431c7261e2eb2a33ef> Merge pull request #179 <https://redirect.github.com/cachix/install-nix-action/issues/179> from joergdw/fix-action-path
- `3eb7a24` <https://github.com/cachix/install-nix-action/commit/3eb7a24508f99341eb0bc0d38e72b87d370f51a3> Merge pull request #178 <https://redirect.github.com/cachix/install-nix-action/issues/178> from cachix/docs/149
- `840ed7c` <https://github.com/cachix/install-nix-action/commit/840ed7ce9ada3a8d0ff69bc6166412e5a51f3b60> Document how to pass env vars to modern nix commands
- `b2f4229` <https://github.com/cachix/install-nix-action/commit/b2f42295335195f8a65f0786d699df4accea6cc4> Fix action to make it work on custom containers;
- `e304541` <https://github.com/cachix/install-nix-action/commit/e304541747dc88aedd826d105fd054d7b2061513> fix #170 <https://redirect.github.com/cachix/install-nix-action/issues/170>
- `3988b72` <https://github.com/cachix/install-nix-action/commit/3988b729f99a669755c5ef20aea9794783503d9d> pin Nix to 2.15.0
- `763a380` <https://github.com/cachix/install-nix-action/commit/763a380571be842cf54ef33c086be2fa7e8dbad9> Bump revision in README
- `67e9fd7` <https://github.com/cachix/install-nix-action/commit/67e9fd765dbe63fabe0ce2bd72f56f9a417696a0> bump revision in readme
- `be4cef7` <https://github.com/cachix/install-nix-action/commit/be4cef7b776998e97233d6e0b84c538eb8122d76> Merge pull request #166 <https://redirect.github.com/cachix/install-nix-action/issues/166> from l0b0/refactor/linting
- Additional commits viewable in compare view <https://github.com/cachix/install-nix-action/compare/v20...v21>

[![Dependabot compatibility score](https://dependabot-badges.githubapp.com/badges/compatibility_score?dependency-name=cachix/install-nix-action&package-manager=github_actions&previous-version=20&new-version=21)](https://docs.github.com/en/github/managing-security-vulnerabilities/about-dependabot-security-updates#about-compatibility-scores)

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
GitHub: https://github.com/NixOS/nixpkgs/pull/234791
base-commit: 4a19e9f705383d7843d475d6a8688722f343ee7c
