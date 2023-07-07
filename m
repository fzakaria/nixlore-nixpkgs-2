From: "philipp" <philipp+dev@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] CRAN and BioC update
Date: Fri, 07 Jul 2023 09:17:41 +0000
Message-ID: <242029.patch.36e6030c1131@nixpkgs.nixlore.dev>
In-Reply-To: <242029@nixpkgs.nixlore.dev>
References: <242029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242029/commits/36e6030c1131a2d5ed2f5a520aeb479c7aebdb3b
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-experiment-packages.nix    |  12 +-
 pkgs/development/r-modules/bioc-packages.nix  |  76 +-
 pkgs/development/r-modules/cran-packages.nix  | 874 ++++++++++--------
 3 files changed, 518 insertions(+), 444 deletions(-)

[nixlore: this patch is 732791 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/36e6030c1131a2d5ed2f5a520aeb479c7aebdb3b.patch
