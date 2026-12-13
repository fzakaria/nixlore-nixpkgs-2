From: "guylamar2006" <guylamar2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.whispers: migrate wrapper to by-name and fix semgrep
Date: Sun, 13 Dec 2026 15:28:12 +0000
Message-ID: <601882.c7675013854@nixpkgs.nixlore.dev>
In-Reply-To: <601882@nixpkgs.nixlore.dev>
References: <601882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601882#issuecomment-7675013854
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## :white_check_mark: `nixpkgs-review` result

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`bda747a`](https://github.com/Defelo/nixpkgs-review-gha/commit/bda747a41a2100557c257fc24e49c0ae3b0d7c70))

Command: `nixpkgs-review pr 601882 --tests`
Commit: [`86d6cf4536b9dab6d648385763c3c702e40c4669`](https://github.com/NixOS/nixpkgs/commit/86d6cf4536b9dab6d648385763c3c702e40c4669) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/86d6cf4536b9dab6d648385763c3c702e40c4669..pull/601882/head))
Merge: [`8e70e09ec01318965504f8f7e916ee8d450409b8`](https://github.com/NixOS/nixpkgs/commit/8e70e09ec01318965504f8f7e916ee8d450409b8)

Logs: https://github.com/guylamar2006/nixpkgs-review-gha/actions/runs/49127040055/attempts/1

---
### `x86_64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.semgrep
- python313Packages.libsast
- python313Packages.whispers
- python314Packages.semgrep
- python314Packages.whispers
- whispers
- swaggerhole
- python314Packages.libsast

---
### `aarch64-linux`

  :white_check_mark: 8 packages built:

- python313Packages.semgrep
- python313Packages.whispers
- python313Packages.libsast
- python314Packages.semgrep
- python314Packages.libsast
- python314Packages.whispers
- swaggerhole
- whispers

---
### `aarch64-darwin` (sandbox = relaxed)

  :white_check_mark: 8 packages built:

- python313Packages.libsast
- python313Packages.semgrep
- python313Packages.whispers
- python314Packages.libsast
- python314Packages.semgrep
- python314Packages.whispers
- swaggerhole
- whispers
