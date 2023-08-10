From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] rPackages: CRAN and BioC update
Date: Thu, 10 Aug 2023 23:24:36 +0000
Message-ID: <248427.patch.720895e124b8@nixpkgs.nixlore.dev>
In-Reply-To: <248427@nixpkgs.nixlore.dev>
References: <248427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248427/commits/720895e124b8e339f595c7712a3d6307a9b7f276
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-experiment-packages.nix    |   32 +-
 pkgs/development/r-modules/bioc-packages.nix  |  226 +-
 pkgs/development/r-modules/cran-packages.nix  | 2262 +++++++++--------
 3 files changed, 1350 insertions(+), 1170 deletions(-)

[nixlore: this patch is 1714701 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/720895e124b8e339f595c7712a3d6307a9b7f276.patch
