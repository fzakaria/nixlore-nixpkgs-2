From: "leiserfg" <leiserfg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_jq_1.6_=E2=86=92_1.7?=
Date: Sat, 16 Sep 2023 20:16:03 +0000
Message-ID: <255527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255527
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: jq
- Latest released version: 1.7

- Current version on the unstable channel: 1.6
- Current version on the stable/release channel: 1.6

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

**Notify maintainers**
@raskin @globin @artturin

I tried to do the bump myself, but Nix complained about a circular dependency between outputs.
the new sha is `sha256-QCoNaXXZRub05ITRqEMgQUoP+Ots9J0sEdFE1NNE22I=`, and the patch is not needed anymore.

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255527
