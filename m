From: "Robin Townsend" <robin@robin.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: 1.19.2 -> 1.19.3
Date: Thu, 08 Dec 2022 18:13:54 +0000
Message-ID: <205159.patch.2fd67cb36dc6@nixpkgs.nixlore.dev>
In-Reply-To: <205159@nixpkgs.nixlore.dev>
References: <205159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205159/commits/2fd67cb36dc6992e1e7871c33ff6cc96636fc201
X-GitHub-Login: robintown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.minecraft.net/en-us/article/minecraft-java-edition-1-19-3
---
 pkgs/games/minecraft-servers/versions.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/minecraft-servers/versions.json b/pkgs/games/minecraft-servers/versions.json
index 8dce87bb301d..b0c4ca19a3e8 100644
--- a/pkgs/games/minecraft-servers/versions.json
+++ b/pkgs/games/minecraft-servers/versions.json
@@ -1,8 +1,8 @@
 {
   "1.19": {
-    "url": "https://piston-data.mojang.com/v1/objects/f69c284232d7c7580bd89a5a4931c3581eae1378/server.jar",
-    "sha1": "f69c284232d7c7580bd89a5a4931c3581eae1378",
-    "version": "1.19.2",
+    "url": "https://piston-data.mojang.com/v1/objects/c9df48efed58511cdd0213c56b9013a7b5c9ac1f/server.jar",
+    "sha1": "c9df48efed58511cdd0213c56b9013a7b5c9ac1f",
+    "version": "1.19.3",
     "javaVersion": 17
   },
   "1.18": {
