From: "Justin Bedo" <cu@cua0.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] rPackages: CRAN and BioC update
Date: Mon, 26 Jun 2023 08:53:57 +0000
Message-ID: <239891.patch.4ef0369ff285@nixpkgs.nixlore.dev>
In-Reply-To: <239891@nixpkgs.nixlore.dev>
References: <239891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239891/commits/4ef0369ff285de5db46cbbec68aa5aabd80cff6a
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../r-modules/bioc-experiment-packages.nix    |    6 +-
 pkgs/development/r-modules/bioc-packages.nix  |  154 +-
 pkgs/development/r-modules/cran-packages.nix  | 1736 +++++++++--------
 3 files changed, 1028 insertions(+), 868 deletions(-)

[nixlore: this patch is 1344661 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/r-modules/bioc-experiment-packages.nix b/pkgs/development/r-modules/bioc-experiment-packages.nix
diff --git a/pkgs/development/r-modules/bioc-packages.nix b/pkgs/development/r-modules/bioc-packages.nix
diff --git a/pkgs/development/r-modules/cran-packages.nix b/pkgs/development/r-modules/cran-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4ef0369ff285de5db46cbbec68aa5aabd80cff6a.patch
