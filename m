From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rPackages: CRAN and BioC update
Date: Sun, 06 Nov 2022 22:16:30 +0000
Message-ID: <199914.patch.3f86920ae8de@nixpkgs.nixlore.dev>
In-Reply-To: <199914@nixpkgs.nixlore.dev>
References: <199914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199914/commits/3f86920ae8de1aea22e16ce6ae7efa82da82692a
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-experiment-packages.nix    |    8 +-
 pkgs/development/r-modules/bioc-packages.nix  |  221 +-
 pkgs/development/r-modules/cran-packages.nix  | 5625 +++++++++--------
 3 files changed, 3186 insertions(+), 2668 deletions(-)

[nixlore: this patch is 3108282 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3f86920ae8de1aea22e16ce6ae7efa82da82692a.patch
