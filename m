From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages: CRAN and BioC update
Date: Wed, 14 Dec 2022 23:50:04 +0000
Message-ID: <206157.patch.7ed992a3fb95@nixpkgs.nixlore.dev>
In-Reply-To: <206157@nixpkgs.nixlore.dev>
References: <206157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206157/commits/7ed992a3fb95d92c4d374df393b9f5fa4abda7d3
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  127 +-
 .../r-modules/bioc-experiment-packages.nix    |  829 ++--
 pkgs/development/r-modules/bioc-packages.nix  | 4327 +++++++++--------
 pkgs/development/r-modules/cran-packages.nix  | 3372 +++++++------
 4 files changed, 4489 insertions(+), 4166 deletions(-)

[nixlore: this patch is 3220037 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7ed992a3fb95d92c4d374df393b9f5fa4abda7d3.patch
