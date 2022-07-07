From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] authelia: init at 4.37.5
Date: Thu, 07 Jul 2022 09:18:58 +0000
Message-ID: <180469.patch.0e0e651dba05@nixpkgs.nixlore.dev>
In-Reply-To: <180469@nixpkgs.nixlore.dev>
References: <180469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180469/commits/0e0e651dba05dfc30c934939d85e9361338b0f3a
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Mostly Void <7rat13@gmail.com>
---
 .../servers/authelia/change-web-out-dir.patch |    13 +
 pkgs/servers/authelia/default.nix             |   110 +
 pkgs/servers/authelia/package-lock.json       | 16137 ++++++++++++++++
 pkgs/servers/authelia/update.sh               |    59 +
 pkgs/top-level/all-packages.nix               |     2 +
 5 files changed, 16321 insertions(+)
 create mode 100644 pkgs/servers/authelia/change-web-out-dir.patch
 create mode 100644 pkgs/servers/authelia/default.nix
 create mode 100644 pkgs/servers/authelia/package-lock.json
 create mode 100755 pkgs/servers/authelia/update.sh

[nixlore: this patch is 628717 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/authelia/change-web-out-dir.patch b/pkgs/servers/authelia/change-web-out-dir.patch
diff --git a/pkgs/servers/authelia/default.nix b/pkgs/servers/authelia/default.nix
diff --git a/pkgs/servers/authelia/package-lock.json b/pkgs/servers/authelia/package-lock.json
diff --git a/pkgs/servers/authelia/update.sh b/pkgs/servers/authelia/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0e0e651dba05dfc30c934939d85e9361338b0f3a.patch
