From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadmin4: 6.8 -> 6.9
Date: Sun, 15 May 2022 17:52:01 +0000
Message-ID: <173175.patch.d0362198f035@nixpkgs.nixlore.dev>
In-Reply-To: <173175@nixpkgs.nixlore.dev>
References: <173175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173175/commits/d0362198f0351b25069738e4db1acd7998b350ef
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/tools/admin/pgadmin/default.nix  |    6 +-
 pkgs/tools/admin/pgadmin/package.json |   12 +-
 pkgs/tools/admin/pgadmin/yarn.lock    | 3161 +++++++++++--------------
 pkgs/tools/admin/pgadmin/yarn.nix     | 2838 ++++++++++------------
 4 files changed, 2683 insertions(+), 3334 deletions(-)

[nixlore: this patch is 550455 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/package.json b/pkgs/tools/admin/pgadmin/package.json
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock
diff --git a/pkgs/tools/admin/pgadmin/yarn.nix b/pkgs/tools/admin/pgadmin/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d0362198f0351b25069738e4db1acd7998b350ef.patch
