From: "legendofmiracles" <legendofmiracles@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] ASF-ui: init
Date: Sat, 04 Dec 2021 01:39:41 +0000
Message-ID: <148541.patch.98ccbafb0597@nixpkgs.nixlore.dev>
In-Reply-To: <148541@nixpkgs.nixlore.dev>
References: <148541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148541/commits/98ccbafb0597848e4cb90688c4f7d679b5242a6a
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/ArchiSteamFarm/web-ui/default.nix    |   40 +
 .../web-ui/node-composition.nix               |   17 +
 .../ArchiSteamFarm/web-ui/node-packages.nix   | 7903 +++++++++++++++++
 .../misc/ArchiSteamFarm/web-ui/update.sh      |   26 +
 pkgs/top-level/all-packages.nix               |    1 +
 5 files changed, 7987 insertions(+)
 create mode 100644 pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix
 create mode 100644 pkgs/applications/misc/ArchiSteamFarm/web-ui/node-composition.nix
 create mode 100644 pkgs/applications/misc/ArchiSteamFarm/web-ui/node-packages.nix
 create mode 100755 pkgs/applications/misc/ArchiSteamFarm/web-ui/update.sh

[nixlore: this patch is 318901 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/default.nix
diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/node-composition.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/node-composition.nix
diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/node-packages.nix b/pkgs/applications/misc/ArchiSteamFarm/web-ui/node-packages.nix
diff --git a/pkgs/applications/misc/ArchiSteamFarm/web-ui/update.sh b/pkgs/applications/misc/ArchiSteamFarm/web-ui/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/98ccbafb0597848e4cb90688c4f7d679b5242a6a.patch
