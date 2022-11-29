From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linux/hardened/patches/6.0: 6.0.8-hardened1 -> 6.0.9-hardened1
Date: Tue, 29 Nov 2022 22:18:12 +0000
Message-ID: <203677.patch.22c597adafdb@nixpkgs.nixlore.dev>
In-Reply-To: <203677@nixpkgs.nixlore.dev>
References: <203677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203677/commits/22c597adafdb7ed5d7b3b3d14f2c1b0e98350100
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 7eb61d56c658..b33449e67fb6 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -52,11 +52,11 @@
     "6.0": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-6.0.8-hardened1.patch",
-            "sha256": "08xvsqb3d0j98n2i4468ja9miydgy3kcrz66fbi1kymn79yam62n",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.0.8-hardened1/linux-hardened-6.0.8-hardened1.patch"
+            "name": "linux-hardened-6.0.9-hardened1.patch",
+            "sha256": "13bi9lbbcv3ydw837sbqs313dxlwpnrp9zy6mz18gqx30pbzzjfs",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/6.0.9-hardened1/linux-hardened-6.0.9-hardened1.patch"
         },
-        "sha256": "0mx2bxgnxm3vz688268939xw90jqci7xn992kfpny74mjqwzir0d",
-        "version": "6.0.8"
+        "sha256": "1irip1yk62carcisxlacwcxsiqib4qswx6h5mfhv8f97x04a4531",
+        "version": "6.0.9"
     }
 }
