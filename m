From: "Elis Hirwing" <elis@hirwing.se>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hotel: init at 0.8.7
Date: Tue, 15 Sep 2020 15:35:49 +0000
Message-ID: <98049.patch.74e953adfc14@nixpkgs.nixlore.dev>
In-Reply-To: <98049@nixpkgs.nixlore.dev>
References: <98049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98049/commits/74e953adfc14fe36fd158c064b3e46346a40883c
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/cluster/hotel/default.nix      |    41 +
 .../networking/cluster/hotel/generate.sh      |     4 +
 .../networking/cluster/hotel/hotel.nix        |    17 +
 .../cluster/hotel/node-packages.nix           | 13225 ++++++++++++++++
 .../networking/cluster/hotel/pkg.json         |     3 +
 pkgs/top-level/all-packages.nix               |     2 +
 6 files changed, 13292 insertions(+)
 create mode 100644 pkgs/applications/networking/cluster/hotel/default.nix
 create mode 100755 pkgs/applications/networking/cluster/hotel/generate.sh
 create mode 100644 pkgs/applications/networking/cluster/hotel/hotel.nix
 create mode 100644 pkgs/applications/networking/cluster/hotel/node-packages.nix
 create mode 100644 pkgs/applications/networking/cluster/hotel/pkg.json

[nixlore: this patch is 488834 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/networking/cluster/hotel/default.nix b/pkgs/applications/networking/cluster/hotel/default.nix
diff --git a/pkgs/applications/networking/cluster/hotel/generate.sh b/pkgs/applications/networking/cluster/hotel/generate.sh
diff --git a/pkgs/applications/networking/cluster/hotel/hotel.nix b/pkgs/applications/networking/cluster/hotel/hotel.nix
diff --git a/pkgs/applications/networking/cluster/hotel/node-packages.nix b/pkgs/applications/networking/cluster/hotel/node-packages.nix
diff --git a/pkgs/applications/networking/cluster/hotel/pkg.json b/pkgs/applications/networking/cluster/hotel/pkg.json
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/74e953adfc14fe36fd158c064b3e46346a40883c.patch
