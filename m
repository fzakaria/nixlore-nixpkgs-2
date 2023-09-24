From: "Hung Tran" <35638399+Pegasust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/lua-modules/overrides.nix
Date: Sun, 24 Sep 2023 02:37:52 +0000
Message-ID: <257003.patch.8e365d35613b@nixpkgs.nixlore.dev>
In-Reply-To: <257003@nixpkgs.nixlore.dev>
References: <257003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257003/commits/8e365d35613bdc43e6c34ac61f3a77b1517a5c3f
X-GitHub-Login: Pegasust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Marc Jakobi <mrcjkb89@outlook.com>
---
 pkgs/development/lua-modules/overrides.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index 868034c58661..070b89795969 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -36,7 +36,6 @@
 , postgresql
 , readline
 , sqlite
-, symlinkJoin
 , unbound
 , vimPlugins
 , vimUtils
