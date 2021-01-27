From: "Jarrod Pas" <jarrod@jarrodpas.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] factorio-experimental, factorio-demo-experimental, factorio-headless-experimental: 1.1.16 -> 1.1.19
Date: Wed, 27 Jan 2021 03:01:22 +0000
Message-ID: <110909.patch.27de17f45ad7@nixpkgs.nixlore.dev>
In-Reply-To: <110909@nixpkgs.nixlore.dev>
References: <110909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110909/commits/27de17f45ad7458894d4eb5237aadb8b083507f7
X-GitHub-Login: jpas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/versions.json | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index 24bd47cc423c..bf55185f349f 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -2,12 +2,12 @@
   "x86_64-linux": {
     "alpha": {
       "experimental": {
-        "name": "factorio_alpha_x64-1.1.16.tar.xz",
+        "name": "factorio_alpha_x64-1.1.19.tar.xz",
         "needsAuth": true,
-        "sha256": "000n19mm7xc1qvc93kakvayjd0j749hv5nrdmsp7vdixcd773vjn",
+        "sha256": "1ip855iaw2pzgijpnp7bazj7qm3zqr2599xzaf7wx8gcdviq1k5r",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.16/alpha/linux64",
-        "version": "1.1.16"
+        "url": "https://factorio.com/get-download/1.1.19/alpha/linux64",
+        "version": "1.1.19"
       },
       "stable": {
         "name": "factorio_alpha_x64-1.0.0.tar.xz",
@@ -20,12 +20,12 @@
     },
     "demo": {
       "experimental": {
-        "name": "factorio_demo_x64-1.1.16.tar.xz",
+        "name": "factorio_demo_x64-1.1.19.tar.xz",
         "needsAuth": false,
-        "sha256": "11nkpx8f3a30i06q7iqds12fiy1q67h64vh72y8x5l4mjg16j1js",
+        "sha256": "1p9avwkdqpaw9insji9v711rylqn9kxg0gzd8s7hdrmci3ah0ifr",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.16/demo/linux64",
-        "version": "1.1.16"
+        "url": "https://factorio.com/get-download/1.1.19/demo/linux64",
+        "version": "1.1.19"
       },
       "stable": {
         "name": "factorio_demo_x64-1.0.0.tar.xz",
@@ -38,12 +38,12 @@
     },
     "headless": {
       "experimental": {
-        "name": "factorio_headless_x64-1.1.16.tar.xz",
+        "name": "factorio_headless_x64-1.1.19.tar.xz",
         "needsAuth": false,
-        "sha256": "02w92sgw4i3k1zywdg30mkr7nfylynsdn7sz5jzslyp0mkglrixi",
+        "sha256": "0w0ir1dzx39vq1w09ikgw956q1ilq6n0cyi50arjhgcqcg44w1ks",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.16/headless/linux64",
-        "version": "1.1.16"
+        "url": "https://factorio.com/get-download/1.1.19/headless/linux64",
+        "version": "1.1.19"
       },
       "stable": {
         "name": "factorio_headless_x64-1.0.0.tar.xz",
