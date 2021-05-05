From: "Jake Gillberg" <jake.gillberg@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] run generate-r-packages.R (cran and bioc*)
Date: Wed, 05 May 2021 17:00:15 +0000
Message-ID: <121819.patch.0ec4668924cb@nixpkgs.nixlore.dev>
In-Reply-To: <121819@nixpkgs.nixlore.dev>
References: <121819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121819/commits/0ec4668924cb5c06508b677399a73fbae5d6e322
X-GitHub-Login: Jake-Gillberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  309 +-
 .../r-modules/bioc-experiment-packages.nix    |  789 ++--
 pkgs/development/r-modules/bioc-packages.nix  | 3808 +++++++++--------
 pkgs/development/r-modules/cran-packages.nix  |  114 +-
 4 files changed, 2550 insertions(+), 2470 deletions(-)

[nixlore: this patch is 1118506 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0ec4668924cb5c06508b677399a73fbae5d6e322.patch
