From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] rPackages: CRAN and BioC update
Date: Tue, 15 Mar 2022 02:37:00 +0000
Message-ID: <164193.patch.f67c61e0d507@nixpkgs.nixlore.dev>
In-Reply-To: <164193@nixpkgs.nixlore.dev>
References: <164193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164193/commits/f67c61e0d507ed352e33be64d0d02b9d6be0488b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-experiment-packages.nix    |    2 +-
 pkgs/development/r-modules/bioc-packages.nix  |  152 +-
 pkgs/development/r-modules/cran-packages.nix  | 2620 +++++++++--------
 3 files changed, 1506 insertions(+), 1268 deletions(-)

[nixlore: this patch is 1731941 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f67c61e0d507ed352e33be64d0d02b9d6be0488b.patch
