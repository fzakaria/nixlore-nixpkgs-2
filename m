From: "xworld21" <xworld21@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] perlPackages.PerlTidy: revert "use shortenPerlShebang on darwin"
Date: Sat, 21 Aug 2021 09:31:23 +0000
Message-ID: <135049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135049
X-GitHub-Login: xworld21
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#113227. This is not necessary anymore after https://github.com/NixOS/nixpkgs/pull/113800 (see also the comments on https://github.com/NixOS/nixpkgs/issues/113330).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/135049
base-commit: 0ee9ae4986d670e4b11498e673a2aafc03aed78c
