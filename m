From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] factorio-experimental: 1.1.43 -> 1.1.44
Date: Tue, 26 Oct 2021 22:57:17 +0000
Message-ID: <143057.patch.9603ad9f17cf@nixpkgs.nixlore.dev>
In-Reply-To: <143057@nixpkgs.nixlore.dev>
References: <143057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143057/commits/9603ad9f17cfb2ad99b839fb0c1213993fab47e6
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/versions.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index 996d6721443d..372158e76516 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -2,12 +2,12 @@
   "x86_64-linux": {
     "alpha": {
       "experimental": {
-        "name": "factorio_alpha_x64-1.1.43.tar.xz",
+        "name": "factorio_alpha_x64-1.1.44.tar.xz",
         "needsAuth": true,
-        "sha256": "1664d4m4pppcgr08av3gg3xmr0wcalm5sym869vcdnfgsgv6jrf2",
+        "sha256": "1isx5s9bx75zkf1m18spmyvlg037ngagz8fjvf3s1a5sq03a7pl3",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.43/alpha/linux64",
-        "version": "1.1.43"
+        "url": "https://factorio.com/get-download/1.1.44/alpha/linux64",
+        "version": "1.1.44"
       },
       "stable": {
         "name": "factorio_alpha_x64-1.1.42.tar.xz",
@@ -30,12 +30,12 @@
     },
     "headless": {
       "experimental": {
-        "name": "factorio_headless_x64-1.1.43.tar.xz",
+        "name": "factorio_headless_x64-1.1.44.tar.xz",
         "needsAuth": false,
-        "sha256": "1b4q9pr50ckjn86qbwrgcm3kzsjq83pd10110kvwyq8qa6may7cy",
+        "sha256": "1inw9zxq5gxiwx594ipfg7d6v5b8lfvp4nyix9x2c84mc4hxv5wm",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.43/headless/linux64",
-        "version": "1.1.43"
+        "url": "https://factorio.com/get-download/1.1.44/headless/linux64",
+        "version": "1.1.44"
       },
       "stable": {
         "name": "factorio_headless_x64-1.1.42.tar.xz",
