From: "Savyasachee Jha" <genghizkhan91@hawkradius.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Mass update of CRAN and BIOC packages
Date: Mon, 01 May 2023 13:36:59 +0000
Message-ID: <229295.patch.d23e7ec198e6@nixpkgs.nixlore.dev>
In-Reply-To: <229295@nixpkgs.nixlore.dev>
References: <229295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229295/commits/d23e7ec198e62f288e5ffdfde93bff296a1efbad
X-GitHub-Login: savyajha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-annotation-packages.nix    |  100 +-
 .../r-modules/bioc-experiment-packages.nix    |  841 ++--
 pkgs/development/r-modules/bioc-packages.nix  | 4417 +++++++++--------
 pkgs/development/r-modules/cran-packages.nix  | 1794 +++----
 4 files changed, 3688 insertions(+), 3464 deletions(-)

[nixlore: this patch is 2470267 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-annotation-packages.nix b/pkgs/development/r-modules/bioc-annotation-packages.nix
diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d23e7ec198e62f288e5ffdfde93bff296a1efbad.patch
