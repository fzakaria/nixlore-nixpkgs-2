From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rPackages: CRAN and BioC update
Date: Thu, 05 May 2022 01:28:46 +0000
Message-ID: <171597.patch.db5e7f7a928f@nixpkgs.nixlore.dev>
In-Reply-To: <171597@nixpkgs.nixlore.dev>
References: <171597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171597/commits/db5e7f7a928f9504ece7dfccce9f52dc36360fbb
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  128 +-
 .../r-modules/bioc-experiment-packages.nix    |  820 ++--
 pkgs/development/r-modules/bioc-packages.nix  | 4179 +++++++++--------
 pkgs/development/r-modules/cran-packages.nix  | 1587 ++++---
 4 files changed, 3430 insertions(+), 3284 deletions(-)

[nixlore: this patch is 2211294 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/db5e7f7a928f9504ece7dfccce9f52dc36360fbb.patch
