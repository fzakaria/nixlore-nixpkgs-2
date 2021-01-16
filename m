From: "Philipp Riegger" <philipp@riegger.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio-headless-experimental, factorio-experimental: 1.1.10 -> 1.1.12
Date: Sat, 16 Jan 2021 16:03:04 +0000
Message-ID: <109544.patch.b87f18e92c96@nixpkgs.nixlore.dev>
In-Reply-To: <109544@nixpkgs.nixlore.dev>
References: <109544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109544/commits/b87f18e92c9691a615cae98a9afb28de71dde8b3
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/versions.json | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index 19edf446864c..10a3e55a94fe 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -2,12 +2,12 @@
   "x86_64-linux": {
     "alpha": {
       "experimental": {
-        "name": "factorio_alpha_x64-1.1.10.tar.xz",
+        "name": "factorio_alpha_x64-1.1.12.tar.xz",
         "needsAuth": true,
-        "sha256": "1vz0av669l6li87sld59v1yjlfxkzwdprbh152wnaym7sgszp3lq",
+        "sha256": "1b6rccm3vvvgs1sky0nrm001hsrzahrd8hc0pgldgyk0i6g5bmss",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.10/alpha/linux64",
-        "version": "1.1.10"
+        "url": "https://factorio.com/get-download/1.1.12/alpha/linux64",
+        "version": "1.1.12"
       },
       "stable": {
         "name": "factorio_alpha_x64-1.0.0.tar.xz",
@@ -20,12 +20,12 @@
     },
     "demo": {
       "experimental": {
-        "name": "factorio_demo_x64-1.1.10.tar.xz",
+        "name": "factorio_demo_x64-1.1.12.tar.xz",
         "needsAuth": false,
-        "sha256": "151crxb5xihj9fygf5n335g342mjmqi9fs1nblx6nspk2s4firwm",
+        "sha256": "037lipqxgfxycjsjffgd6rnx3xv62r40fmkyarcclww3yi596zrw",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.10/demo/linux64",
-        "version": "1.1.10"
+        "url": "https://factorio.com/get-download/1.1.12/demo/linux64",
+        "version": "1.1.12"
       },
       "stable": {
         "name": "factorio_demo_x64-1.0.0.tar.xz",
@@ -38,12 +38,12 @@
     },
     "headless": {
       "experimental": {
-        "name": "factorio_headless_x64-1.1.10.tar.xz",
+        "name": "factorio_headless_x64-1.1.12.tar.xz",
         "needsAuth": false,
-        "sha256": "1132spanr8w71v6y6ynd9ciy22nk60mz4vdaxgdnwmjd8yfbg1d7",
+        "sha256": "0chgv7ymsiz4rrjmp04ckdhk2yzgi4ly7rwl0nv2fswajhl7ngmf",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.10/headless/linux64",
-        "version": "1.1.10"
+        "url": "https://factorio.com/get-download/1.1.12/headless/linux64",
+        "version": "1.1.12"
       },
       "stable": {
         "name": "factorio_headless_x64-1.0.0.tar.xz",
