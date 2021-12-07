From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/29] rPackages: CRAN and BioC update
Date: Tue, 07 Dec 2021 07:56:04 +0000
Message-ID: <149281.patch.20de18c0a660@nixpkgs.nixlore.dev>
In-Reply-To: <149281@nixpkgs.nixlore.dev>
References: <149281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149281/commits/20de18c0a660865ec92d13369362be82438106c9
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    | 364 ++++++-------
 .../r-modules/bioc-experiment-packages.nix    | 120 ++---
 pkgs/development/r-modules/bioc-packages.nix  |  44 +-
 pkgs/development/r-modules/cran-packages.nix  | 501 ++++++++++--------
 4 files changed, 540 insertions(+), 489 deletions(-)

[nixlore: this patch is 550058 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/20de18c0a660865ec92d13369362be82438106c9.patch
