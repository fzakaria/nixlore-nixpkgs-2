From: "Elliot" <hack00mind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2raya: init at 2.0.0
Date: Tue, 06 Dec 2022 15:51:28 +0000
Message-ID: <204807.patch.08d651764f59@nixpkgs.nixlore.dev>
In-Reply-To: <204807@nixpkgs.nixlore.dev>
References: <204807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204807/commits/08d651764f5955acd3800c65bff4934762dd2f41
X-GitHub-Login: Eliot00
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update nixos/modules/services/networking/v2raya.nix

Co-authored-by: zendo <linzway@qq.com>

Update nixos/modules/services/networking/v2raya.nix

Co-authored-by: zendo <linzway@qq.com>

Update pkgs/tools/networking/v2raya/default.nix

Co-authored-by: zendo <linzway@qq.com>

Update pkgs/tools/networking/v2raya/default.nix

Co-authored-by: zendo <linzway@qq.com>

Update nixos/modules/services/networking/v2raya.nix

Co-authored-by: zendo <linzway@qq.com>

Update pkgs/tools/networking/v2raya/default.nix

Co-authored-by: zendo <linzway@qq.com>

Update nixos/modules/services/networking/v2raya.nix

Co-authored-by: zendo <linzway@qq.com>
---
 .../from_md/release-notes/rl-2305.section.xml |     8 +
 .../manual/release-notes/rl-2305.section.md   |     2 +
 nixos/modules/module-list.nix                 |     1 +
 nixos/modules/services/networking/v2raya.nix  |    39 +
 pkgs/tools/networking/v2raya/default.nix      |    71 +
 pkgs/tools/networking/v2raya/package.json     |    52 +
 pkgs/tools/networking/v2raya/yarn.lock        |  9381 ++++++++++++++
 pkgs/tools/networking/v2raya/yarn.nix         | 10101 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |     2 +
 9 files changed, 19657 insertions(+)
 create mode 100644 nixos/modules/services/networking/v2raya.nix
 create mode 100644 pkgs/tools/networking/v2raya/default.nix
 create mode 100644 pkgs/tools/networking/v2raya/package.json
 create mode 100644 pkgs/tools/networking/v2raya/yarn.lock
 create mode 100644 pkgs/tools/networking/v2raya/yarn.nix

[nixlore: this patch is 878425 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2305.section.xml
diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
diff --git a/nixos/modules/services/networking/v2raya.nix b/nixos/modules/services/networking/v2raya.nix
diff --git a/pkgs/tools/networking/v2raya/default.nix b/pkgs/tools/networking/v2raya/default.nix
diff --git a/pkgs/tools/networking/v2raya/package.json b/pkgs/tools/networking/v2raya/package.json
diff --git a/pkgs/tools/networking/v2raya/yarn.lock b/pkgs/tools/networking/v2raya/yarn.lock
diff --git a/pkgs/tools/networking/v2raya/yarn.nix b/pkgs/tools/networking/v2raya/yarn.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/08d651764f5955acd3800c65bff4934762dd2f41.patch
