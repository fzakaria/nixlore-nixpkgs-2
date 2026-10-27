From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nab: 0.0.22 -> 0.0.30
Date: Tue, 27 Oct 2026 21:51:01 +0000
Message-ID: <579807.c6454509995@nixpkgs.nixlore.dev>
In-Reply-To: <579807@nixpkgs.nixlore.dev>
References: <579807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579807#issuecomment-6454509995
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261027215101.s1FA5iI-rI1UJQRWak462UffHSMNWxJf-5b7OpITVLE@z>

## :x: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`08d322f`](https://github.com/Defelo/nixpkgs-review-gha/commit/08d322f98af5676447217afe674f81cc5fe18627))

Command: `nixpkgs-review pr 579807 --tests`
Commit: [`72a1de45eb1ba740d367dc7d424e04682a0d0d6c`](https://github.com/NixOS/nixpkgs/commit/72a1de45eb1ba740d367dc7d424e04682a0d0d6c) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/72a1de45eb1ba740d367dc7d424e04682a0d0d6c..pull/579807/head))
Merge: [`c9cc5d0050ce4b3e64a25e63fb17fa79ffcdc49b`](https://github.com/NixOS/nixpkgs/commit/c9cc5d0050ce4b3e64a25e63fb17fa79ffcdc49b)

Logs: https://github.com/mdaniels5757/nixpkgs-review-gha/actions/runs/40589519823/attempts/1

---
### `x86_64-linux`

  :x: 15 packages failed to build:

- python313Packages.nab-index
- python313Packages.nab (python313Packages.nab-markersets.tests.nab, python313Packages.nab-project.tests.nab, python313Packages.nab-provider.tests.nab, python313Packages.nab-resolver.tests.nab, python313Packages.nab-index.tests.nab)
- python313Packages.nab-markersets
- python313Packages.nab-project
- python313Packages.nab-provider
- python313Packages.nab-resolver
- python313Packages.pipdeptree
- nab
- python314Packages.nab (python314Packages.nab-index.tests.nab)
- python314Packages.nab-markersets
- python314Packages.nab-project
- python314Packages.nab-provider
- python314Packages.nab-resolver
- python314Packages.pipdeptree
- python314Packages.nab-index

---
### `aarch64-linux`

  :x: 15 packages failed to build:

- nab
- python313Packages.nab-index
- python313Packages.nab-markersets
- python313Packages.nab (python313Packages.nab-markersets.tests.nab, python313Packages.nab-project.tests.nab, python313Packages.nab-provider.tests.nab, python313Packages.nab-resolver.tests.nab, python313Packages.nab-index.tests.nab)
- python313Packages.nab-project
- python313Packages.nab-provider
- python313Packages.nab-resolver
- python313Packages.pipdeptree
- python314Packages.nab (python314Packages.nab-index.tests.nab)
- python314Packages.nab-markersets
- python314Packages.nab-project
- python314Packages.nab-provider
- python314Packages.nab-resolver
- python314Packages.pipdeptree
- python314Packages.nab-index

---
### `aarch64-darwin` (sandbox = true)

  :x: 15 packages failed to build:

- nab
- python313Packages.nab (python313Packages.nab-index.tests.nab, python313Packages.nab-markersets.tests.nab, python313Packages.nab-project.tests.nab, python313Packages.nab-provider.tests.nab, python313Packages.nab-resolver.tests.nab)
- python313Packages.nab-index
- python313Packages.nab-markersets
- python313Packages.nab-project
- python313Packages.nab-provider
- python313Packages.nab-resolver
- python313Packages.pipdeptree
- python314Packages.nab (python314Packages.nab-index.tests.nab, python314Packages.nab-markersets.tests.nab, python314Packages.nab-project.tests.nab, python314Packages.nab-provider.tests.nab, python314Packages.nab-resolver.tests.nab)
- python314Packages.nab-index
- python314Packages.nab-markersets
- python314Packages.nab-project
- python314Packages.nab-provider
- python314Packages.nab-resolver
- python314Packages.pipdeptree
