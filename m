From: =?utf-8?q?Janne_He=C3=9F?= <janne@hess.ooo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/12] perlPackages: Regenerate metadata (phase 2)
Date: Mon, 22 Aug 2022 09:37:51 +0000
Message-ID: <187842.patch.98716fb27113@nixpkgs.nixlore.dev>
In-Reply-To: <187842@nixpkgs.nixlore.dev>
References: <187842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187842/commits/98716fb27113517c8547e1a6a4e5b4c9d7ddacd8
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the automated phase, fetching stuff from metacpan
---
 .../perl-modules/Percona-Toolkit/default.nix  |    6 +-
 pkgs/top-level/perl-packages.nix              | 2022 ++++++++++-------
 2 files changed, 1195 insertions(+), 833 deletions(-)

[nixlore: this patch is 338944 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/perl-modules/Percona-Toolkit/default.nix b/pkgs/development/perl-modules/Percona-Toolkit/default.nix
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/98716fb27113517c8547e1a6a4e5b4c9d7ddacd8.patch
