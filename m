From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/29] rPackages: CRAN and BioC update
Date: Tue, 07 Dec 2021 07:56:07 +0000
Message-ID: <149281.patch.31eccf77fdab@nixpkgs.nixlore.dev>
In-Reply-To: <149281@nixpkgs.nixlore.dev>
References: <149281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149281/commits/31eccf77fdab279cc9a023a51abbe267a389d1ab
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    | 364 +++++------
 .../r-modules/bioc-experiment-packages.nix    | 120 ++--
 pkgs/development/r-modules/bioc-packages.nix  |  52 +-
 pkgs/development/r-modules/cran-packages.nix  | 582 ++++++++++--------
 4 files changed, 587 insertions(+), 531 deletions(-)

[nixlore: this patch is 625885 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/31eccf77fdab279cc9a023a51abbe267a389d1ab.patch
