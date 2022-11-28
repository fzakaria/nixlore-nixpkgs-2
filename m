From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] meshcentral: 1.0.18 -> 1.1.0
Date: Mon, 28 Nov 2022 21:49:53 +0000
Message-ID: <203517.patch.7373a7248c8c@nixpkgs.nixlore.dev>
In-Reply-To: <203517@nixpkgs.nixlore.dev>
References: <203517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203517/commits/7373a7248c8c90f5e082c6ee6e3a2c4fbf273e07
X-GitHub-Login: gefla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/meshcentral/default.nix      |   14 +-
 .../meshcentral/fix-js-include-paths.patch    |   31 +
 pkgs/tools/admin/meshcentral/package.json     |   28 +-
 pkgs/tools/admin/meshcentral/yarn.lock        | 4318 ++++++++++++-----
 pkgs/tools/admin/meshcentral/yarn.nix         | 4246 ++++++++++++----
 5 files changed, 6549 insertions(+), 2088 deletions(-)
 create mode 100644 pkgs/tools/admin/meshcentral/fix-js-include-paths.patch

[nixlore: this patch is 785287 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/meshcentral/default.nix b/pkgs/tools/admin/meshcentral/default.nix
diff --git a/pkgs/tools/admin/meshcentral/fix-js-include-paths.patch b/pkgs/tools/admin/meshcentral/fix-js-include-paths.patch
diff --git a/pkgs/tools/admin/meshcentral/package.json b/pkgs/tools/admin/meshcentral/package.json
diff --git a/pkgs/tools/admin/meshcentral/yarn.lock b/pkgs/tools/admin/meshcentral/yarn.lock
diff --git a/pkgs/tools/admin/meshcentral/yarn.nix b/pkgs/tools/admin/meshcentral/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7373a7248c8c90f5e082c6ee6e3a2c4fbf273e07.patch
