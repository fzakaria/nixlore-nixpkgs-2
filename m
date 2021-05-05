From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] treewide: remove worldofpeace from meta.maintainers
Date: Wed, 05 May 2021 09:30:11 +0000
Message-ID: <121780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121780
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(It was requested by them.)
I left one case due to fetching from their personal repo:
pkgs/desktops/pantheon/desktop/extra-elementary-contracts/default.nix

Refs:
https://discourse.nixos.org/t/walking-away-from-the-project/12320
https://github.com/NixOS/nixpkgs/issues/121769#issuecomment-832495582

**EDIT**: after discussion we added more `meta.maintainers` changes into the PR.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/121780
base-commit: 7ea6fae80235106e53fbda1cdc7845fe6778381f
