From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make-initrd: fix #132059
Date: Mon, 02 Aug 2021 21:13:33 +0000
Message-ID: <132458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132458
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] Tested `nixos/tests/boot.nix` on `x86_64-linux`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

Fixes https://github.com/nixos/nixpkgs/issues/132059.

cc @ius, thanks for reporting!

---
GitHub: https://github.com/NixOS/nixpkgs/pull/132458
base-commit: 3a3f82631fa60bece8a7d499eee29e522c770fd8
