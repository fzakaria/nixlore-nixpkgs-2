From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] rPackages: CRAN and BioC update
Date: Mon, 10 Jan 2022 21:22:44 +0000
Message-ID: <154339.patch.02c59ff6e0d1@nixpkgs.nixlore.dev>
In-Reply-To: <154339@nixpkgs.nixlore.dev>
References: <154339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154339/commits/02c59ff6e0d12c54c639f19029c3391762b4b2ee
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-experiment-packages.nix    |   2 +-
 pkgs/development/r-modules/bioc-packages.nix  |  38 +-
 pkgs/development/r-modules/cran-packages.nix  | 635 ++++++++++--------
 3 files changed, 366 insertions(+), 309 deletions(-)

[nixlore: this patch is 508440 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/02c59ff6e0d12c54c639f19029c3391762b4b2ee.patch
