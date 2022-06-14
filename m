From: =?utf-8?q?Jakub_Koz=C5=82owski?= <kubukoz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] scala-cli: 0.1.5 -> 0.1.6
Date: Tue, 14 Jun 2022 22:30:08 +0000
Message-ID: <177690.patch.2db7bc424f51@nixpkgs.nixlore.dev>
In-Reply-To: <177690@nixpkgs.nixlore.dev>
References: <177690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177690/commits/2db7bc424f51285e3f63c937d5ca7be5768af0e9
X-GitHub-Login: mickours
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bab6e2925668d59aada968fec93930d26dbbfec0)
---
 .../development/tools/build-managers/scala-cli/sources.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/build-managers/scala-cli/sources.json b/pkgs/development/tools/build-managers/scala-cli/sources.json
index a69e67d3bf8d..eaa53705260a 100644
--- a/pkgs/development/tools/build-managers/scala-cli/sources.json
+++ b/pkgs/development/tools/build-managers/scala-cli/sources.json
@@ -1,13 +1,13 @@
 {
-  "version": "0.1.5",
+  "version": "0.1.6",
   "assets": {
     "x86_64-darwin": {
       "asset": "scala-cli-x86_64-apple-darwin.gz",
-      "sha256": "1sczbvvhh1ff8mdb6zj4q3fnrz1qsqmr58jlb1s3fy1wv2p5ywxl"
+      "sha256": "1wcm47x0w4gdhkqrqjn0qvgnn36c707mz9m260pdnnffja203vyr"
     },
     "x86_64-linux": {
       "asset": "scala-cli-x86_64-pc-linux.gz",
-      "sha256": "1ahvjgcghh1pmgfsajg0b8bf5aaqxdx0f6b6qgljs0xfqm7zs05v"
+      "sha256": "1jwv67p2r6kxqlz8p2zvk5g5jdswl8cymj822b88lbp78a497kc6"
     }
   }
 }
