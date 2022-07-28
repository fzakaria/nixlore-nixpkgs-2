From: "Robin Townsend" <robin@robin.town>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minecraft-server: 1.19 -> 1.19.1
Date: Thu, 28 Jul 2022 02:31:27 +0000
Message-ID: <183181.patch.3f273311ae24@nixpkgs.nixlore.dev>
In-Reply-To: <183181@nixpkgs.nixlore.dev>
References: <183181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183181/commits/3f273311ae244708549cb0c978a0e20f0e1463ec
X-GitHub-Login: robintown
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-servers/versions.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/minecraft-servers/versions.json b/pkgs/games/minecraft-servers/versions.json
index 319c7cbac147..6d5155b769dc 100644
--- a/pkgs/games/minecraft-servers/versions.json
+++ b/pkgs/games/minecraft-servers/versions.json
@@ -1,8 +1,8 @@
 {
   "1.19": {
-    "url": "https://launcher.mojang.com/v1/objects/e00c4052dac1d59a1188b2aa9d5a87113aaf1122/server.jar",
-    "sha1": "e00c4052dac1d59a1188b2aa9d5a87113aaf1122",
-    "version": "1.19",
+    "url": "https://piston-data.mojang.com/v1/objects/8399e1211e95faa421c1507b322dbeae86d604df/server.jar",
+    "sha1": "8399e1211e95faa421c1507b322dbeae86d604df",
+    "version": "1.19.1",
     "javaVersion": 17
   },
   "1.18": {
