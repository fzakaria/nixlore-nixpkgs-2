From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Aarch64 darwin eval
Date: Tue, 01 Jun 2021 09:21:01 +0000
Message-ID: <125184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125184
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes required for `nix-build pkgs/top-level/release.nix -A tarball` to pass when using aarch64-darwin as supported platform.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/125184
base-commit: 95222ea78011226872735fff0260b4debb045a3a
