From: "florian on nixos (Florian Brandes)" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin4: 6.3 -> 6.5
Date: Sat, 26 Feb 2022 13:05:09 +0000
Message-ID: <161965.patch.0afa5a144439@nixpkgs.nixlore.dev>
In-Reply-To: <161965@nixpkgs.nixlore.dev>
References: <161965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161965/commits/0afa5a144439f544c195ce796e91a2b5d7bce2d7
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: florian on nixos (Florian Brandes) <florian.brandes@posteo.de>
---
 pkgs/tools/admin/pgadmin/default.nix  |    4 +-
 pkgs/tools/admin/pgadmin/package.json |    5 +-
 pkgs/tools/admin/pgadmin/yarn.lock    |  136 +-
 pkgs/tools/admin/pgadmin/yarn.nix     | 2758 +++++++++++++------------
 4 files changed, 1463 insertions(+), 1440 deletions(-)

[nixlore: this patch is 521338 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/package.json b/pkgs/tools/admin/pgadmin/package.json
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock
diff --git a/pkgs/tools/admin/pgadmin/yarn.nix b/pkgs/tools/admin/pgadmin/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0afa5a144439f544c195ce796e91a2b5d7bce2d7.patch
