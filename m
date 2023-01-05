From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] libjxl: cherry-pick patch to fix tests
Date: Thu, 05 Jan 2023 08:15:40 +0000
Message-ID: <209139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209139
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The committed-upstream-but-unreleased patch cherry-picked by this commit fixes test failures on riscv64, ia64, and ppc64.

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209139
base-commit: 0c8280b1c44e44e777ab06be5887a2326e6b59fc
