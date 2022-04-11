From: "Sebastian Blunt" <nix@sebastianblunt.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cyberchef: init at 9.37.3
Date: Mon, 11 Apr 2022 04:05:11 +0000
Message-ID: <168222.patch.4f25fc9836d3@nixpkgs.nixlore.dev>
In-Reply-To: <168222@nixpkgs.nixlore.dev>
References: <168222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168222/commits/4f25fc9836d3b53f6b9e8f38b7488d1455cee49a
X-GitHub-Login: sebastianblunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/cyberchef/default.nix       |    83 +
 pkgs/tools/misc/cyberchef/node-env.nix      |   598 +
 pkgs/tools/misc/cyberchef/node-packages.nix | 13256 ++++++++++++++++++
 pkgs/tools/misc/cyberchef/package.json      |   179 +
 pkgs/tools/misc/cyberchef/supplement.json   |     3 +
 pkgs/tools/misc/cyberchef/supplement.nix    |   200 +
 pkgs/tools/misc/cyberchef/update.sh         |    30 +
 pkgs/top-level/all-packages.nix             |     2 +
 8 files changed, 14351 insertions(+)
 create mode 100644 pkgs/tools/misc/cyberchef/default.nix
 create mode 100644 pkgs/tools/misc/cyberchef/node-env.nix
 create mode 100644 pkgs/tools/misc/cyberchef/node-packages.nix
 create mode 100644 pkgs/tools/misc/cyberchef/package.json
 create mode 100644 pkgs/tools/misc/cyberchef/supplement.json
 create mode 100644 pkgs/tools/misc/cyberchef/supplement.nix
 create mode 100755 pkgs/tools/misc/cyberchef/update.sh

[nixlore: this patch is 553828 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/misc/cyberchef/default.nix b/pkgs/tools/misc/cyberchef/default.nix
diff --git a/pkgs/tools/misc/cyberchef/node-env.nix b/pkgs/tools/misc/cyberchef/node-env.nix
diff --git a/pkgs/tools/misc/cyberchef/node-packages.nix b/pkgs/tools/misc/cyberchef/node-packages.nix
diff --git a/pkgs/tools/misc/cyberchef/package.json b/pkgs/tools/misc/cyberchef/package.json
diff --git a/pkgs/tools/misc/cyberchef/supplement.json b/pkgs/tools/misc/cyberchef/supplement.json
diff --git a/pkgs/tools/misc/cyberchef/supplement.nix b/pkgs/tools/misc/cyberchef/supplement.nix
diff --git a/pkgs/tools/misc/cyberchef/update.sh b/pkgs/tools/misc/cyberchef/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4f25fc9836d3b53f6b9e8f38b7488d1455cee49a.patch
