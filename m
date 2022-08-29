From: "Bill Ewanick" <bill@ewanick.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyperspace-cli: remove
Date: Mon, 29 Aug 2022 17:49:51 +0000
Message-ID: <188834.patch.3ee25a45edd1@nixpkgs.nixlore.dev>
In-Reply-To: <188834@nixpkgs.nixlore.dev>
References: <188834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188834/commits/3ee25a45edd13c0e6ea893f48fa7942fb24f7812
X-GitHub-Login: billewanick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/main-programs.nix           |    1 -
 .../node-packages/node-packages.json          |    1 -
 .../node-packages/node-packages.nix           | 3913 +++++++----------
 pkgs/development/node-packages/overrides.nix  |    7 -
 pkgs/top-level/aliases.nix                    |    1 +
 pkgs/top-level/all-packages.nix               |    2 -
 6 files changed, 1523 insertions(+), 2402 deletions(-)

[nixlore: this patch is 347237 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/main-programs.nix b/pkgs/development/node-packages/main-programs.nix
diff --git a/pkgs/development/node-packages/node-packages.json b/pkgs/development/node-packages/node-packages.json
diff --git a/pkgs/development/node-packages/node-packages.nix b/pkgs/development/node-packages/node-packages.nix
diff --git a/pkgs/development/node-packages/overrides.nix b/pkgs/development/node-packages/overrides.nix
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/3ee25a45edd13c0e6ea893f48fa7942fb24f7812.patch
