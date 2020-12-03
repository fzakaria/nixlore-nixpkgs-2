From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_factorio-experimental,_factorio-headless-experiment?= =?utf-8?q?al:_1.1.3_=E2=86=92_1.1.4?=
Date: Thu, 03 Dec 2020 16:53:22 +0000
Message-ID: <105805.patch.41742f113903@nixpkgs.nixlore.dev>
In-Reply-To: <105805@nixpkgs.nixlore.dev>
References: <105805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105805/commits/41742f11390368fa4222eed574ce996cc58ef13f
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/versions.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index a76f5abc1475..b82652d21c10 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -2,12 +2,12 @@
   "x86_64-linux": {
     "alpha": {
       "experimental": {
-        "name": "factorio_alpha_x64-1.1.3.tar.xz",
+        "name": "factorio_alpha_x64-1.1.4.tar.xz",
         "needsAuth": true,
-        "sha256": "0lsgj7361bf9zhidp4hpdhb9jj7wgcw7s0q5bpqbigbnz848m3lm",
+        "sha256": "0gg10pk0qb44iizwvlzndjr2xkygqzaxmhp9bam7gz86b5cxs0cl",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.3/alpha/linux64",
-        "version": "1.1.3"
+        "url": "https://factorio.com/get-download/1.1.4/alpha/linux64",
+        "version": "1.1.4"
       },
       "stable": {
         "name": "factorio_alpha_x64-1.0.0.tar.xz",
@@ -38,12 +38,12 @@
     },
     "headless": {
       "experimental": {
-        "name": "factorio_headless_x64-1.1.3.tar.xz",
+        "name": "factorio_headless_x64-1.1.4.tar.xz",
         "needsAuth": false,
-        "sha256": "1164hbbd1b33hjnvjm079czjypj837gpjp2i4f23rkd4qmjpl0dj",
+        "sha256": "085lpblysh126y38z01f358xcpwmx1a6hcjlc66aw5ff6bp36yq8",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.3/headless/linux64",
-        "version": "1.1.3"
+        "url": "https://factorio.com/get-download/1.1.4/headless/linux64",
+        "version": "1.1.4"
       },
       "stable": {
         "name": "factorio_headless_x64-1.0.0.tar.xz",
