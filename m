From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] rPackages: CRAN and BioC update
Date: Mon, 10 Jan 2022 21:22:46 +0000
Message-ID: <154339.patch.18b3b8e2a796@nixpkgs.nixlore.dev>
In-Reply-To: <154339@nixpkgs.nixlore.dev>
References: <154339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154339/commits/18b3b8e2a79606b913dfaafcd1d1c68f61b14128
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |    2 +-
 .../r-modules/bioc-experiment-packages.nix    |    8 +-
 pkgs/development/r-modules/bioc-packages.nix  |  109 +-
 pkgs/development/r-modules/cran-packages.nix  | 1309 +++++++++--------
 4 files changed, 770 insertions(+), 658 deletions(-)

[nixlore: this patch is 995468 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/18b3b8e2a79606b913dfaafcd1d1c68f61b14128.patch
