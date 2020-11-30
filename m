From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio-experimental, factorio-headless-experimental: 1.1.2 -> 1.1.3
Date: Mon, 30 Nov 2020 18:04:48 +0000
Message-ID: <105471.patch.e555cb3a33b7@nixpkgs.nixlore.dev>
In-Reply-To: <105471@nixpkgs.nixlore.dev>
References: <105471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105471/commits/e555cb3a33b778227c60587eb66c538403bf9cf9
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/versions.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index 82ab40ec3cbe..a76f5abc1475 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -2,12 +2,12 @@
   "x86_64-linux": {
     "alpha": {
       "experimental": {
-        "name": "factorio_alpha_x64-1.1.2.tar.xz",
+        "name": "factorio_alpha_x64-1.1.3.tar.xz",
         "needsAuth": true,
-        "sha256": "0cmia16d5dhy3f8mck926d7rrnavxmvb6a72ymjllxm37slsx60j",
+        "sha256": "0lsgj7361bf9zhidp4hpdhb9jj7wgcw7s0q5bpqbigbnz848m3lm",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.2/alpha/linux64",
-        "version": "1.1.2"
+        "url": "https://factorio.com/get-download/1.1.3/alpha/linux64",
+        "version": "1.1.3"
       },
       "stable": {
         "name": "factorio_alpha_x64-1.0.0.tar.xz",
@@ -38,12 +38,12 @@
     },
     "headless": {
       "experimental": {
-        "name": "factorio_headless_x64-1.1.2.tar.xz",
+        "name": "factorio_headless_x64-1.1.3.tar.xz",
         "needsAuth": false,
-        "sha256": "0x3lwz11z8cczqr5i799m4yg8x3yk6h5qz48pfzw4l2ikrrwgahd",
+        "sha256": "1164hbbd1b33hjnvjm079czjypj837gpjp2i4f23rkd4qmjpl0dj",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.2/headless/linux64",
-        "version": "1.1.2"
+        "url": "https://factorio.com/get-download/1.1.3/headless/linux64",
+        "version": "1.1.3"
       },
       "stable": {
         "name": "factorio_headless_x64-1.0.0.tar.xz",
