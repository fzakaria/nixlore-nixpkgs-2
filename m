From: "Alexander Sieg" <alex@xanderio.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] outline: 0.68.1 -> 0.69.2
Date: Wed, 26 Jul 2023 10:29:15 +0000
Message-ID: <245515.patch.83d6c8633fc0@nixpkgs.nixlore.dev>
In-Reply-To: <245515@nixpkgs.nixlore.dev>
References: <245515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245515/commits/83d6c8633fc0dde518962a96425340e6081f9bd7
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 74bc42615c1ebb79fea3b4ea614f2fbc4754f62d)
---
 nixos/modules/services/web-apps/outline.nix   |   19 +-
 pkgs/servers/web-apps/outline/default.nix     |   29 +-
 .../web-apps/outline/sequelize-command.patch  |   31 +-
 pkgs/servers/web-apps/outline/yarn.lock       | 7931 ++++++-----------
 pkgs/servers/web-apps/outline/yarn.nix        | 6422 ++++---------
 5 files changed, 4585 insertions(+), 9847 deletions(-)

[nixlore: this patch is 1062832 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/modules/services/web-apps/outline.nix b/nixos/modules/services/web-apps/outline.nix
diff --git a/pkgs/servers/web-apps/outline/default.nix b/pkgs/servers/web-apps/outline/default.nix
diff --git a/pkgs/servers/web-apps/outline/sequelize-command.patch b/pkgs/servers/web-apps/outline/sequelize-command.patch
diff --git a/pkgs/servers/web-apps/outline/yarn.lock b/pkgs/servers/web-apps/outline/yarn.lock
diff --git a/pkgs/servers/web-apps/outline/yarn.nix b/pkgs/servers/web-apps/outline/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/83d6c8633fc0dde518962a96425340e6081f9bd7.patch
