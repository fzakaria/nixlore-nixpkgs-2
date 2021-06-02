From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] factorio-experimental: 1.1.33 -> 1.1.34
Date: Wed, 02 Jun 2021 20:36:50 +0000
Message-ID: <125422.patch.266fa7f015da@nixpkgs.nixlore.dev>
In-Reply-To: <125422@nixpkgs.nixlore.dev>
References: <125422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125422/commits/266fa7f015da93d062b4b78cd2e3659bc61e6d25
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/versions.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index dd96172572a9..fa459c6f5eb9 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -2,12 +2,12 @@
   "x86_64-linux": {
     "alpha": {
       "experimental": {
-        "name": "factorio_alpha_x64-1.1.33.tar.xz",
+        "name": "factorio_alpha_x64-1.1.34.tar.xz",
         "needsAuth": true,
-        "sha256": "0qgr609w8pgjpmh8ycf0b846v0i019b393x71i790lb7vcygl2aa",
+        "sha256": "1gba6ivxdhj8khk6kfja2nzvqbbjlq1gzk8vlb23mkzqcmf4gnqc",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.33/alpha/linux64",
-        "version": "1.1.33"
+        "url": "https://factorio.com/get-download/1.1.34/alpha/linux64",
+        "version": "1.1.34"
       },
       "stable": {
         "name": "factorio_alpha_x64-1.1.34.tar.xz",
@@ -38,12 +38,12 @@
     },
     "headless": {
       "experimental": {
-        "name": "factorio_headless_x64-1.1.33.tar.xz",
+        "name": "factorio_headless_x64-1.1.34.tar.xz",
         "needsAuth": false,
-        "sha256": "0iv667l25aaij3g9v3mqxhkpphfbc6dhdghsg5qdw4l59vh6fpd4",
+        "sha256": "0sfafdvfhhvxnhf7q23xnvckx8nihg5xzzc6dw39a3iprwhr75i1",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.33/headless/linux64",
-        "version": "1.1.33"
+        "url": "https://factorio.com/get-download/1.1.34/headless/linux64",
+        "version": "1.1.34"
       },
       "stable": {
         "name": "factorio_headless_x64-1.1.34.tar.xz",
