From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] rPackages: CRAN and BioC update
Date: Thu, 05 May 2022 01:28:50 +0000
Message-ID: <171597.patch.f07c969b8d08@nixpkgs.nixlore.dev>
In-Reply-To: <171597@nixpkgs.nixlore.dev>
References: <171597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171597/commits/f07c969b8d083c0b3fa57726c961d33c39c5734b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-experiment-packages.nix    |  809 ++--
 pkgs/development/r-modules/bioc-packages.nix  | 4121 +++++++++--------
 pkgs/development/r-modules/cran-packages.nix  | 2709 +++++------
 3 files changed, 3883 insertions(+), 3756 deletions(-)

[nixlore: this patch is 2701509 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f07c969b8d083c0b3fa57726c961d33c39c5734b.patch
