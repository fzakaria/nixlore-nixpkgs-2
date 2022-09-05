From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/19] linux/hardened/patches/5.19: 5.19.6-hardened1 -> 5.19.7-hardened1
Date: Mon, 05 Sep 2022 17:14:14 +0000
Message-ID: <189883.patch.e625be87584a@nixpkgs.nixlore.dev>
In-Reply-To: <189883@nixpkgs.nixlore.dev>
References: <189883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189883/commits/e625be87584aa13c997d1e5e835ac751f25acbbc
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index d0dd22b386fb..fcdff857f18e 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -52,12 +52,12 @@
     "5.19": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.19.6-hardened1.patch",
-            "sha256": "1lx4li0f0j6wmh3p75hr2qa780ckybhma8s34p6xlbvxz054ncpr",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.19.6-hardened1/linux-hardened-5.19.6-hardened1.patch"
+            "name": "linux-hardened-5.19.7-hardened1.patch",
+            "sha256": "0yln7ixslhy9vqghxqn6hg8zfbwfibphgk7q817w9lrffhvy3vzr",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.19.7-hardened1/linux-hardened-5.19.7-hardened1.patch"
         },
-        "sha256": "0fm6xysg5mjfig0jils700ph83mvvkl27ix757260i31mwjgi921",
-        "version": "5.19.6"
+        "sha256": "17qr061b617g64s60svw7lf9s5vn5zwd1y96cwckjpr5shcn1fxq",
+        "version": "5.19.7"
     },
     "5.4": {
         "patch": {
