From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] factorio-experimental, factorio-headless-experimental: 1.1.7 -> 1.1.8
Date: Fri, 08 Jan 2021 00:18:16 +0000
Message-ID: <108736.patch.cf58429db8dc@nixpkgs.nixlore.dev>
In-Reply-To: <108736@nixpkgs.nixlore.dev>
References: <108736@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108736/commits/cf58429db8dcd6a5541581ad4784402ef46c96f4
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/factorio/versions.json | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/games/factorio/versions.json b/pkgs/games/factorio/versions.json
index 840913550f77..f484d3304cb5 100644
--- a/pkgs/games/factorio/versions.json
+++ b/pkgs/games/factorio/versions.json
@@ -2,12 +2,12 @@
   "x86_64-linux": {
     "alpha": {
       "experimental": {
-        "name": "factorio_alpha_x64-1.1.7.tar.xz",
+        "name": "factorio_alpha_x64-1.1.8.tar.xz",
         "needsAuth": true,
-        "sha256": "0wqrs5w5giybq47hfv5wwg7c36351kfsa5x06nvxls2znyl43qv8",
+        "sha256": "1zvjmdmvp05yr8lln4hsa184hl115sv9xz1dwxa3cb827f5ndd6m",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.7/alpha/linux64",
-        "version": "1.1.7"
+        "url": "https://factorio.com/get-download/1.1.8/alpha/linux64",
+        "version": "1.1.8"
       },
       "stable": {
         "name": "factorio_alpha_x64-1.0.0.tar.xz",
@@ -38,12 +38,12 @@
     },
     "headless": {
       "experimental": {
-        "name": "factorio_headless_x64-1.1.7.tar.xz",
+        "name": "factorio_headless_x64-1.1.8.tar.xz",
         "needsAuth": false,
-        "sha256": "1s52p6cvd2v0pmj4gppc2pf8r6bpbzkmwpw8451j3ic58fhjvypr",
+        "sha256": "1j2nmm61c99qis8fkc1gp5i3fj3vmc2mfds7lw4gfr9kr956cjhf",
         "tarDirectory": "x64",
-        "url": "https://factorio.com/get-download/1.1.7/headless/linux64",
-        "version": "1.1.7"
+        "url": "https://factorio.com/get-download/1.1.8/headless/linux64",
+        "version": "1.1.8"
       },
       "stable": {
         "name": "factorio_headless_x64-1.0.0.tar.xz",
