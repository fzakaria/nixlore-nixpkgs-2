From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_factorio-headless-experimental,_factorio-experiment?= =?utf-8?q?al:_1.1.10_=E2=86=92_1.1.11?=
Date: Thu, 14 Jan 2021 18:35:04 +0000
Message-ID: <109390.patch.ab2b6f212fa2@nixpkgs.nixlore.dev>
In-Reply-To: <109390@nixpkgs.nixlore.dev>
References: <109390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109390/commits/ab2b6f212fa2dc78129cdad6c55b3038bf078b17
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/versions.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index 19edf446864c..a04e64d261b4 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -2,12 +2,12 @@
   "x86_64-linux": {
     "alpha": {
       "experimental": {
-        "name": "factorio_alpha_x64-1.1.10.tar.xz",
+        "name": "factorio_alpha_x64-1.1.11.tar.xz",
         "needsAuth": true,
-        "sha256": "1vz0av669l6li87sld59v1yjlfxkzwdprbh152wnaym7sgszp3lq",
+        "sha256": "1hqj6c1yldcfs7ha2zbvvy12bfymaa2lbxhj65by6k0q8qc46iyv",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.10/alpha/linux64",
-        "version": "1.1.10"
+        "url": "https://factorio.com/get-download/1.1.11/alpha/linux64",
+        "version": "1.1.11"
       },
       "stable": {
         "name": "factorio_alpha_x64-1.0.0.tar.xz",
@@ -38,12 +38,12 @@
     },
     "headless": {
       "experimental": {
-        "name": "factorio_headless_x64-1.1.10.tar.xz",
+        "name": "factorio_headless_x64-1.1.11.tar.xz",
         "needsAuth": false,
-        "sha256": "1132spanr8w71v6y6ynd9ciy22nk60mz4vdaxgdnwmjd8yfbg1d7",
+        "sha256": "1144jnhynzzcr7xbzb178ys2f0gpvs1qs09mdq49wgysabxri379",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.10/headless/linux64",
-        "version": "1.1.10"
+        "url": "https://factorio.com/get-download/1.1.11/headless/linux64",
+        "version": "1.1.11"
       },
       "stable": {
         "name": "factorio_headless_x64-1.0.0.tar.xz",
