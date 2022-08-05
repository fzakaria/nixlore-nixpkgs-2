From: "Robin Townsend" <robin@robin.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: 1.19.1 -> 1.19.2
Date: Fri, 05 Aug 2022 17:22:39 +0000
Message-ID: <185283.patch.195d38508ce4@nixpkgs.nixlore.dev>
In-Reply-To: <185283@nixpkgs.nixlore.dev>
References: <185283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185283/commits/195d38508ce4dfb302e815a4a3162c0883122213
X-GitHub-Login: robintown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.minecraft.net/en-us/article/minecraft-java-edition-1-19-2
---
 pkgs/games/minecraft-servers/versions.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/minecraft-servers/versions.json b/pkgs/games/minecraft-servers/versions.json
index 6d5155b769dc..8dce87bb301d 100644
--- a/pkgs/games/minecraft-servers/versions.json
+++ b/pkgs/games/minecraft-servers/versions.json
@@ -1,8 +1,8 @@
 {
   "1.19": {
-    "url": "https://piston-data.mojang.com/v1/objects/8399e1211e95faa421c1507b322dbeae86d604df/server.jar",
-    "sha1": "8399e1211e95faa421c1507b322dbeae86d604df",
-    "version": "1.19.1",
+    "url": "https://piston-data.mojang.com/v1/objects/f69c284232d7c7580bd89a5a4931c3581eae1378/server.jar",
+    "sha1": "f69c284232d7c7580bd89a5a4931c3581eae1378",
+    "version": "1.19.2",
     "javaVersion": 17
   },
   "1.18": {
