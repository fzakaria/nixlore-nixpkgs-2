From: "Uday Mehta" <udaymehta.1011@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Updated to latest version
Date: Wed, 31 Aug 2022 08:25:36 +0000
Message-ID: <189086.patch.3e1da2fc920a@nixpkgs.nixlore.dev>
In-Reply-To: <189086@nixpkgs.nixlore.dev>
References: <189086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189086/commits/3e1da2fc920abf4cc21c61622eb6aaa0ac621a20
X-GitHub-Login: atanhx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/anytype/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/anytype/default.nix b/pkgs/applications/misc/anytype/default.nix
index 07cbee42694d..c695aee82c8f 100644
--- a/pkgs/applications/misc/anytype/default.nix
+++ b/pkgs/applications/misc/anytype/default.nix
@@ -2,7 +2,7 @@
 
 let
   pname = "anytype";
-  version = "0.25.4";
+  version = "0.28.0";
   name = "Anytype-${version}";
   nameExecutable = pname;
   src = fetchurl {
