From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] outline: 0.69.2 -> 0.70.2
Date: Thu, 13 Jul 2023 10:32:52 +0000
Message-ID: <243243.patch.b926effb7684@nixpkgs.nixlore.dev>
In-Reply-To: <243243@nixpkgs.nixlore.dev>
References: <243243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243243/commits/b926effb7684c54b85362e38d773393e165bba78
X-GitHub-Login: fomichevmi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../manual/release-notes/rl-2311.section.md   |    2 +
 nixos/modules/services/web-apps/outline.nix   |   57 +-
 pkgs/servers/web-apps/outline/default.nix     |   17 +-
 .../web-apps/outline/sequelize-command.patch  |   22 -
 pkgs/servers/web-apps/outline/yarn.lock       | 2233 ++++++++---------
 pkgs/servers/web-apps/outline/yarn.nix        | 1864 +++++++-------
 6 files changed, 1984 insertions(+), 2211 deletions(-)
 delete mode 100644 pkgs/servers/web-apps/outline/sequelize-command.patch

[nixlore: this patch is 355119 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
diff --git a/pkgs/servers/web-apps/outline/sequelize-command.patch b/pkgs/servers/web-apps/outline/sequelize-command.patch
diff --git a/pkgs/servers/web-apps/outline/yarn.lock b/pkgs/servers/web-apps/outline/yarn.lock
diff --git a/pkgs/servers/web-apps/outline/yarn.nix b/pkgs/servers/web-apps/outline/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b926effb7684c54b85362e38d773393e165bba78.patch
