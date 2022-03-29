From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pgadimin4: 6.5 -> 6.7
Date: Tue, 29 Mar 2022 13:53:58 +0000
Message-ID: <166250.patch.4c1596384cc1@nixpkgs.nixlore.dev>
In-Reply-To: <166250@nixpkgs.nixlore.dev>
References: <166250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166250/commits/4c1596384cc18e79e3672eb163e05485a78d521e
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 nixos/tests/pgadmin4.nix              |    1 +
 pkgs/tools/admin/pgadmin/default.nix  |   12 +-
 pkgs/tools/admin/pgadmin/package.json |   17 +-
 pkgs/tools/admin/pgadmin/yarn.lock    | 1556 +++++++++++++++++++++++--
 pkgs/tools/admin/pgadmin/yarn.nix     | 1480 +++++++++++++++++++++--
 5 files changed, 2868 insertions(+), 198 deletions(-)

[nixlore: this patch is 266847 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/tests/pgadmin4.nix b/nixos/tests/pgadmin4.nix
diff --git a/pkgs/tools/admin/pgadmin/default.nix b/pkgs/tools/admin/pgadmin/default.nix
diff --git a/pkgs/tools/admin/pgadmin/package.json b/pkgs/tools/admin/pgadmin/package.json
diff --git a/pkgs/tools/admin/pgadmin/yarn.lock b/pkgs/tools/admin/pgadmin/yarn.lock
diff --git a/pkgs/tools/admin/pgadmin/yarn.nix b/pkgs/tools/admin/pgadmin/yarn.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/4c1596384cc18e79e3672eb163e05485a78d521e.patch
