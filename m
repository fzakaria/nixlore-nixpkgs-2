From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] linux/hardened/patches/5.4: 5.4.201-hardened1 -> 5.4.202-hardened1
Date: Thu, 07 Jul 2022 18:03:27 +0000
Message-ID: <180559.patch.5049610a2c96@nixpkgs.nixlore.dev>
In-Reply-To: <180559@nixpkgs.nixlore.dev>
References: <180559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180559/commits/5049610a2c9655119fd83286cc89327fb6fc9c5f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f8b452f1278baa0530d354facfbcd7ead5a9f773)
---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index c4f5c25dcf78..e60cfeaec7fb 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -52,11 +52,11 @@
     "5.4": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.4.201-hardened1.patch",
-            "sha256": "1l0qgkwsp12wn2k78m04bpb88qknckbwn6610xj9jxvhq0n0qg4l",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.4.201-hardened1/linux-hardened-5.4.201-hardened1.patch"
+            "name": "linux-hardened-5.4.202-hardened1.patch",
+            "sha256": "1gkgipw7ic0l3gh6haylcyss46wbph7zhx91fdp4na20jy4dxrzv",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.4.202-hardened1/linux-hardened-5.4.202-hardened1.patch"
         },
-        "sha256": "0qbfqfca4ism7k7y8grjqsxby3j50ach576szrljxxy140qxfgc1",
-        "version": "5.4.201"
+        "sha256": "0gak58h5l2d8rmbmjw48460bgqi73yf1m7swsbbhfsmbkvhvr8aw",
+        "version": "5.4.202"
     }
 }
