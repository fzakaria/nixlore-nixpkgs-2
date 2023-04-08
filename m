From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] factorio-experimental: 1.1.80 -> 1.1.81
Date: Sat, 08 Apr 2023 04:56:44 +0000
Message-ID: <225257.patch.05a5046b445e@nixpkgs.nixlore.dev>
In-Reply-To: <225257@nixpkgs.nixlore.dev>
References: <225257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225257/commits/05a5046b445e19afa54a0b920f535dfad31eff9e
X-GitHub-Login: ocfox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/versions.json | 24 ++++++++++++------------
 1 file changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index 0eaf6b8e779e..b68634b80bc3 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -2,12 +2,12 @@
   "x86_64-linux": {
     "alpha": {
       "experimental": {
-        "name": "factorio_alpha_x64-1.1.80.tar.xz",
+        "name": "factorio_alpha_x64-1.1.81.tar.xz",
         "needsAuth": true,
-        "sha256": "084j0vb3xp57c0i01jqfxnp8ky6c9rid5yx96l8jqg51071wai6g",
+        "sha256": "0a8wql8lqlf7jd2bgsgqvkl62jz4gym03iwccif4xc5y1f8sqh32",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.80/alpha/linux64",
-        "version": "1.1.80"
+        "url": "https://factorio.com/get-download/1.1.81/alpha/linux64",
+        "version": "1.1.81"
       },
       "stable": {
         "name": "factorio_alpha_x64-1.1.80.tar.xz",
@@ -20,12 +20,12 @@
     },
     "demo": {
       "experimental": {
-        "name": "factorio_demo_x64-1.1.78.tar.xz",
+        "name": "factorio_demo_x64-1.1.81.tar.xz",
         "needsAuth": false,
-        "sha256": "0q3jymggrxvh32kb0gxqx7py536r6kb1vxvjh96zl8pk6zy3l0s9",
+        "sha256": "1rj6bcir4jjs23yh07w64rygf67xkpsvgi6byxmrhcv5pi1vavgj",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.78/demo/linux64",
-        "version": "1.1.78"
+        "url": "https://factorio.com/get-download/1.1.81/demo/linux64",
+        "version": "1.1.81"
       },
       "stable": {
         "name": "factorio_demo_x64-1.1.76.tar.xz",
@@ -38,12 +38,12 @@
     },
     "headless": {
       "experimental": {
-        "name": "factorio_headless_x64-1.1.80.tar.xz",
+        "name": "factorio_headless_x64-1.1.81.tar.xz",
         "needsAuth": false,
-        "sha256": "0db6g50gwcq2lwlgagc7in12wag6siwcldlq367x2h0d2q0rxj36",
+        "sha256": "1ibz80bc45lasmy46657awq002gs93nzgirli7zrwcdps50d7vbl",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.80/headless/linux64",
-        "version": "1.1.80"
+        "url": "https://factorio.com/get-download/1.1.81/headless/linux64",
+        "version": "1.1.81"
       },
       "stable": {
         "name": "factorio_headless_x64-1.1.80.tar.xz",
