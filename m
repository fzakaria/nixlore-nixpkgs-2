From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: CRAN and BioC update
Date: Tue, 12 Apr 2022 23:48:53 +0000
Message-ID: <168422.patch.6675a16146bb@nixpkgs.nixlore.dev>
In-Reply-To: <168422@nixpkgs.nixlore.dev>
References: <168422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168422/commits/6675a16146bb25c5728d340fa40e989fe24eedb9
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |    3 +-
 .../r-modules/bioc-experiment-packages.nix    |    6 +-
 pkgs/development/r-modules/bioc-packages.nix  |  114 +-
 pkgs/development/r-modules/cran-packages.nix  | 2422 +++++++++--------
 4 files changed, 1355 insertions(+), 1190 deletions(-)

[nixlore: this patch is 1608233 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/6675a16146bb25c5728d340fa40e989fe24eedb9.patch
