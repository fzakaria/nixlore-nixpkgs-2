From: "ocfox" <i@ocfox.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] factorio: 1.1.77 -> 1.1.80
Date: Sat, 08 Apr 2023 04:56:42 +0000
Message-ID: <225257.patch.02c1d132478b@nixpkgs.nixlore.dev>
In-Reply-To: <225257@nixpkgs.nixlore.dev>
References: <225257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225257/commits/02c1d132478b5e479d5e5d13b26f5ef77fee72d5
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/versions.json | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index 1662e6a198a9..e989991a407a 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -2,12 +2,12 @@
   "x86_64-linux": {
     "alpha": {
       "experimental": {
-        "name": "factorio_alpha_x64-1.1.77.tar.xz",
+        "name": "factorio_alpha_x64-1.1.80.tar.xz",
         "needsAuth": true,
-        "sha256": "1qcjp51sykq0ygq4j4zih3yp1x517b2j54xfyi8g4minfk57zwk9",
+        "sha256": "084j0vb3xp57c0i01jqfxnp8ky6c9rid5yx96l8jqg51071wai6g",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.77/alpha/linux64",
-        "version": "1.1.77"
+        "url": "https://factorio.com/get-download/1.1.80/alpha/linux64",
+        "version": "1.1.80"
       },
       "stable": {
         "name": "factorio_alpha_x64-1.1.76.tar.xz",
@@ -20,12 +20,12 @@
     },
     "demo": {
       "experimental": {
-        "name": "factorio_demo_x64-1.1.76.tar.xz",
+        "name": "factorio_demo_x64-1.1.78.tar.xz",
         "needsAuth": false,
-        "sha256": "0f3m0p5baakc6cv9fr3rwyq39bydraji9wh3ivblg1mj6dwpqnlj",
+        "sha256": "0q3jymggrxvh32kb0gxqx7py536r6kb1vxvjh96zl8pk6zy3l0s9",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.76/demo/linux64",
-        "version": "1.1.76"
+        "url": "https://factorio.com/get-download/1.1.78/demo/linux64",
+        "version": "1.1.78"
       },
       "stable": {
         "name": "factorio_demo_x64-1.1.76.tar.xz",
@@ -38,12 +38,12 @@
     },
     "headless": {
       "experimental": {
-        "name": "factorio_headless_x64-1.1.77.tar.xz",
+        "name": "factorio_headless_x64-1.1.80.tar.xz",
         "needsAuth": false,
-        "sha256": "1ygzlr26bp7l9znbjyqj7il6yq9faxjfr6cvfqbs8ls66qiv0ls6",
+        "sha256": "0db6g50gwcq2lwlgagc7in12wag6siwcldlq367x2h0d2q0rxj36",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.77/headless/linux64",
-        "version": "1.1.77"
+        "url": "https://factorio.com/get-download/1.1.80/headless/linux64",
+        "version": "1.1.80"
       },
       "stable": {
         "name": "factorio_headless_x64-1.1.76.tar.xz",
