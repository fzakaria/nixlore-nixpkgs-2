From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] rPackages: update package set
Date: Mon, 27 Sep 2021 08:23:28 +0000
Message-ID: <139609.patch.f9067c45f1ba@nixpkgs.nixlore.dev>
In-Reply-To: <139609@nixpkgs.nixlore.dev>
References: <139609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139609/commits/f9067c45f1bab132bbdb3070148490ae6c2358fa
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  511 +-
 .../r-modules/bioc-experiment-packages.nix    |  795 +-
 pkgs/development/r-modules/bioc-packages.nix  | 3916 +++++-----
 pkgs/development/r-modules/cran-packages.nix  | 6947 +++++++++--------
 4 files changed, 6497 insertions(+), 5672 deletions(-)

[nixlore: this patch is 4135535 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f9067c45f1bab132bbdb3070148490ae6c2358fa.patch
