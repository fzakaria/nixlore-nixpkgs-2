From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio-headless-experimental, factorio-experimental: 1.1.8 -> 1.1.10
Date: Thu, 14 Jan 2021 14:42:53 +0000
Message-ID: <109366.patch.9dda7b9ac312@nixpkgs.nixlore.dev>
In-Reply-To: <109366@nixpkgs.nixlore.dev>
References: <109366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109366/commits/9dda7b9ac312d3798ba93a25b9d45694af4ccd3d
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/versions.json | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index f484d3304cb5..19edf446864c 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -2,12 +2,12 @@
   "x86_64-linux": {
     "alpha": {
       "experimental": {
-        "name": "factorio_alpha_x64-1.1.8.tar.xz",
+        "name": "factorio_alpha_x64-1.1.10.tar.xz",
         "needsAuth": true,
-        "sha256": "1zvjmdmvp05yr8lln4hsa184hl115sv9xz1dwxa3cb827f5ndd6m",
+        "sha256": "1vz0av669l6li87sld59v1yjlfxkzwdprbh152wnaym7sgszp3lq",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.8/alpha/linux64",
-        "version": "1.1.8"
+        "url": "https://factorio.com/get-download/1.1.10/alpha/linux64",
+        "version": "1.1.10"
       },
       "stable": {
         "name": "factorio_alpha_x64-1.0.0.tar.xz",
@@ -20,12 +20,12 @@
     },
     "demo": {
       "experimental": {
-        "name": "factorio_demo_x64-1.0.0.tar.xz",
+        "name": "factorio_demo_x64-1.1.10.tar.xz",
         "needsAuth": false,
-        "sha256": "0h9cqbp143w47zcl4qg4skns4cngq0k40s5jwbk0wi5asjz8whqn",
+        "sha256": "151crxb5xihj9fygf5n335g342mjmqi9fs1nblx6nspk2s4firwm",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.0.0/demo/linux64",
-        "version": "1.0.0"
+        "url": "https://factorio.com/get-download/1.1.10/demo/linux64",
+        "version": "1.1.10"
       },
       "stable": {
         "name": "factorio_demo_x64-1.0.0.tar.xz",
@@ -38,12 +38,12 @@
     },
     "headless": {
       "experimental": {
-        "name": "factorio_headless_x64-1.1.8.tar.xz",
+        "name": "factorio_headless_x64-1.1.10.tar.xz",
         "needsAuth": false,
-        "sha256": "1j2nmm61c99qis8fkc1gp5i3fj3vmc2mfds7lw4gfr9kr956cjhf",
+        "sha256": "1132spanr8w71v6y6ynd9ciy22nk60mz4vdaxgdnwmjd8yfbg1d7",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.8/headless/linux64",
-        "version": "1.1.8"
+        "url": "https://factorio.com/get-download/1.1.10/headless/linux64",
+        "version": "1.1.10"
       },
       "stable": {
         "name": "factorio_headless_x64-1.0.0.tar.xz",
