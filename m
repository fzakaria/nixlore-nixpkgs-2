From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] rPackages: CRAN and BioC update
Date: Wed, 09 Feb 2022 23:47:14 +0000
Message-ID: <158840.patch.dc636edd7420@nixpkgs.nixlore.dev>
In-Reply-To: <158840@nixpkgs.nixlore.dev>
References: <158840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158840/commits/dc636edd7420a2d840f80265bec50949d0473f33
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |    2 +-
 .../r-modules/bioc-experiment-packages.nix    |    6 +-
 pkgs/development/r-modules/bioc-packages.nix  |  100 +-
 pkgs/development/r-modules/cran-packages.nix  | 1973 +++++++++--------
 4 files changed, 1145 insertions(+), 936 deletions(-)

[nixlore: this patch is 1372477 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/dc636edd7420a2d840f80265bec50949d0473f33.patch
