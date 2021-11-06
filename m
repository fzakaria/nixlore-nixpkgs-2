From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] rPackages: CRAN and BioC update
Date: Sat, 06 Nov 2021 00:24:27 +0000
Message-ID: <144820.patch.3c6769b9758c@nixpkgs.nixlore.dev>
In-Reply-To: <144820@nixpkgs.nixlore.dev>
References: <144820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144820/commits/3c6769b9758c97f8f1a374cbc5e2f06e789d1cbc
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  309 +-
 .../r-modules/bioc-experiment-packages.nix    |  808 ++--
 pkgs/development/r-modules/bioc-packages.nix  | 4063 +++++++++--------
 pkgs/development/r-modules/cran-packages.nix  |  765 ++--
 4 files changed, 3062 insertions(+), 2883 deletions(-)

[nixlore: this patch is 1672071 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3c6769b9758c97f8f1a374cbc5e2f06e789d1cbc.patch
