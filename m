From: "K1aymore" <klaymorer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] Fix trailing whitespace
Date: Sun, 06 Nov 2022 19:59:27 +0000
Message-ID: <199893.patch.7a65e2c77eea@nixpkgs.nixlore.dev>
In-Reply-To: <199893@nixpkgs.nixlore.dev>
References: <199893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199893/commits/7a65e2c77eea886293838608f9e7c438903d7cfd
X-GitHub-Login: K1aymore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/minecraft-servers/servers.json | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/games/minecraft-servers/servers.json b/pkgs/games/minecraft-servers/servers.json
index c5287ef04f20..9f872077164b 100644
--- a/pkgs/games/minecraft-servers/servers.json
+++ b/pkgs/games/minecraft-servers/servers.json
@@ -125,7 +125,6 @@
     "javaVersion": 8,
     "modloader": "vanilla"
   },
-
   "forge-1.19": {
     "url": "https://maven.minecraftforge.net/net/minecraftforge/forge/1.19.2-43.1.1/forge-1.19.2-43.1.1-installer.jar",
     "sha1": "k7l9yb9gqilaisy03ahcwgnw2y3yf36y",
@@ -230,8 +229,7 @@
     "version": "1.5.2",
     "javaVersion": 8,
     "modloader": "forge"
-  }, 
-
+  },
   "fabric-1.19": {
     "url": "https://meta.fabricmc.net/v2/versions/loader/1.19.2/0.14.10/0.11.1/server/jar",
     "sha1": "3w4b5p9b6m0dbcvv75imfbqb4y8g0bd1",
@@ -275,4 +273,3 @@
     "modloader": "fabric"
   }
 }
-
