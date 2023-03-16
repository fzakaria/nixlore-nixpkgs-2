From: "Felix Buehler" <account@buehler.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ariang: init 1.3.3
Date: Thu, 16 Mar 2023 20:43:33 +0000
Message-ID: <221539.patch.4d3bb49e8f73@nixpkgs.nixlore.dev>
In-Reply-To: <221539@nixpkgs.nixlore.dev>
References: <221539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221539/commits/4d3bb49e8f7376d4db8688f6a803a4cc1840bab3
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/ariang/default.nix          |    61 +
 pkgs/servers/ariang/node-composition.nix |    17 +
 pkgs/servers/ariang/node-deps.nix        | 10503 +++++++++++++++++++++
 pkgs/servers/ariang/update.sh            |    31 +
 pkgs/top-level/all-packages.nix          |     2 +
 5 files changed, 10614 insertions(+)
 create mode 100644 pkgs/servers/ariang/default.nix
 create mode 100644 pkgs/servers/ariang/node-composition.nix
 create mode 100644 pkgs/servers/ariang/node-deps.nix
 create mode 100755 pkgs/servers/ariang/update.sh

[nixlore: this patch is 408444 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/servers/ariang/default.nix b/pkgs/servers/ariang/default.nix
diff --git a/pkgs/servers/ariang/node-composition.nix b/pkgs/servers/ariang/node-composition.nix
diff --git a/pkgs/servers/ariang/node-deps.nix b/pkgs/servers/ariang/node-deps.nix
diff --git a/pkgs/servers/ariang/update.sh b/pkgs/servers/ariang/update.sh
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4d3bb49e8f7376d4db8688f6a803a4cc1840bab3.patch
