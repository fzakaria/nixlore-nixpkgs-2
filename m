From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio-experimental, factorio-headless-experimental: 1.1.4 -> 1.1.5
Date: Fri, 04 Dec 2020 19:42:16 +0000
Message-ID: <105907.patch.ff9d4cc09beb@nixpkgs.nixlore.dev>
In-Reply-To: <105907@nixpkgs.nixlore.dev>
References: <105907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105907/commits/ff9d4cc09bebc4e0b762a7e5b68fe1a6dc1b6c19
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/versions.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index b82652d21c10..b4c905450355 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -2,12 +2,12 @@
   "x86_64-linux": {
     "alpha": {
       "experimental": {
-        "name": "factorio_alpha_x64-1.1.4.tar.xz",
+        "name": "factorio_alpha_x64-1.1.5.tar.xz",
         "needsAuth": true,
-        "sha256": "0gg10pk0qb44iizwvlzndjr2xkygqzaxmhp9bam7gz86b5cxs0cl",
+        "sha256": "17hm62mhldms41wv0vv2bzg8zg1mg7ga61h3yzw9dfvic661khmp",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.4/alpha/linux64",
-        "version": "1.1.4"
+        "url": "https://factorio.com/get-download/1.1.5/alpha/linux64",
+        "version": "1.1.5"
       },
       "stable": {
         "name": "factorio_alpha_x64-1.0.0.tar.xz",
@@ -38,12 +38,12 @@
     },
     "headless": {
       "experimental": {
-        "name": "factorio_headless_x64-1.1.4.tar.xz",
+        "name": "factorio_headless_x64-1.1.5.tar.xz",
         "needsAuth": false,
-        "sha256": "085lpblysh126y38z01f358xcpwmx1a6hcjlc66aw5ff6bp36yq8",
+        "sha256": "1s4ajj8kkz1q5rivv2q6c8ii73nxa11g4fs6hic3r43l52n89ml1",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.4/headless/linux64",
-        "version": "1.1.4"
+        "url": "https://factorio.com/get-download/1.1.5/headless/linux64",
+        "version": "1.1.5"
       },
       "stable": {
         "name": "factorio_headless_x64-1.0.0.tar.xz",
