From: "Francesco Gazzetta" <fgaz@fgaz.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mindustry,mindustry-server: remove trailing space
Date: Tue, 01 Dec 2020 15:36:02 +0000
Message-ID: <105590.patch.b478a41584e0@nixpkgs.nixlore.dev>
In-Reply-To: <105590@nixpkgs.nixlore.dev>
References: <105590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105590/commits/b478a41584e00cfd0db568a7e56631445c7887b2
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/mindustry/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/games/mindustry/default.nix b/pkgs/games/mindustry/default.nix
index cc5080b4a917..d87a1cadd989 100644
--- a/pkgs/games/mindustry/default.nix
+++ b/pkgs/games/mindustry/default.nix
@@ -130,4 +130,3 @@ stdenv.mkDerivation rec {
     platforms = platforms.all;
   };
 }
-
