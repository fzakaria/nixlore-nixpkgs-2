From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] linux/hardened/patches/5.15: 5.15.58-hardened1 -> 5.15.59-hardened1
Date: Thu, 11 Aug 2022 17:18:34 +0000
Message-ID: <186129.patch.098db285ccc2@nixpkgs.nixlore.dev>
In-Reply-To: <186129@nixpkgs.nixlore.dev>
References: <186129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186129/commits/098db285ccc20a89e27157ada976e1b2d0a5a64c
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 61e57623efc5..4a79f30ef23f 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -32,12 +32,12 @@
     "5.15": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.15.58-hardened1.patch",
-            "sha256": "1c2friimfzi5i0x76z66wdgkfafly1rhpy8zzs7li3s79d22138k",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.15.58-hardened1/linux-hardened-5.15.58-hardened1.patch"
+            "name": "linux-hardened-5.15.59-hardened1.patch",
+            "sha256": "08vw8f420nld6bs854m9z2w9kg6cbdav08j99fbivda5zlf8bm18",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.15.59-hardened1/linux-hardened-5.15.59-hardened1.patch"
         },
-        "sha256": "1a2gzjfymfafvk8cvibr1zdfydzxg0c5j772c9hqwcabkibxjnyp",
-        "version": "5.15.58"
+        "sha256": "1jxw6fnc7yaw7r6193wy6l8wdlpy3frw48drnc3dnh3k0m1cdpg6",
+        "version": "5.15.59"
     },
     "5.18": {
         "patch": {
