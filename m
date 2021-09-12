From: "Mauricio Scheffer" <mauricioscheffer@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exo-procman: init at 2021.09.09
Date: Sun, 12 Sep 2021 15:44:13 +0000
Message-ID: <137542.patch.b44854d08f09@nixpkgs.nixlore.dev>
In-Reply-To: <137542@nixpkgs.nixlore.dev>
References: <137542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137542/commits/b44854d08f09e541820d1b2160565cf3db3a8c66
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/exo/default.nix       |    81 +
 pkgs/development/tools/exo/frontend.nix      |    17 +
 pkgs/development/tools/exo/node-env.nix      |   567 +
 pkgs/development/tools/exo/node-packages.nix | 14809 +++++++++++++++++
 pkgs/top-level/all-packages.nix              |     2 +
 5 files changed, 15476 insertions(+)
 create mode 100644 pkgs/development/tools/exo/default.nix
 create mode 100644 pkgs/development/tools/exo/frontend.nix
 create mode 100644 pkgs/development/tools/exo/node-env.nix
 create mode 100644 pkgs/development/tools/exo/node-packages.nix

[nixlore: this patch is 610468 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/tools/exo/default.nix b/pkgs/development/tools/exo/default.nix
diff --git a/pkgs/development/tools/exo/frontend.nix b/pkgs/development/tools/exo/frontend.nix
diff --git a/pkgs/development/tools/exo/node-env.nix b/pkgs/development/tools/exo/node-env.nix
diff --git a/pkgs/development/tools/exo/node-packages.nix b/pkgs/development/tools/exo/node-packages.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b44854d08f09e541820d1b2160565cf3db3a8c66.patch
