From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libxcrypt tracking issue for Haskell
Date: Mon, 17 Oct 2022 09:05:59 +0000
Message-ID: <196378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196378
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* [x] Initial adjustments for packages depending on `libcrypt` (https://github.com/NixOS/nixpkgs/pull/181764)
* [x] Test and merge `libNixName` resolver update for `cabal2nix` (https://github.com/NixOS/cabal2nix/pull/576)
* [x] Regenerate package set and drop `libxcrypt` overrides after `staging-next` is merged (#195862)
* [x] Release updated `cabal2nix`, so that it'll be shipped with 22.11 (but do not backport to 22.05)
* [x] Ship cabal2nix 2.19.1 in nixpkgs

cc @NixOS/haskell

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196378
