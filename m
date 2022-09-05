From: "superherointj" <5861043+superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] linux/hardened/patches/5.15: 5.15.64-hardened1 -> 5.15.65-hardened1
Date: Mon, 05 Sep 2022 17:14:13 +0000
Message-ID: <189883.patch.c908068ca680@nixpkgs.nixlore.dev>
In-Reply-To: <189883@nixpkgs.nixlore.dev>
References: <189883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189883/commits/c908068ca68060f2237ebde6e338acb9e71e3f44
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 9053d6ef088b..d0dd22b386fb 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -32,12 +32,12 @@
     "5.15": {
         "patch": {
             "extra": "-hardened1",
-            "name": "linux-hardened-5.15.64-hardened1.patch",
-            "sha256": "08hj5rx37vmw8mapzz15smpp775vrzhbfh2i0xps5qwi9majywrf",
-            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.15.64-hardened1/linux-hardened-5.15.64-hardened1.patch"
+            "name": "linux-hardened-5.15.65-hardened1.patch",
+            "sha256": "18g75aqb74bnwix2k3583cl8v139k53qgyi77ixbf87xlpj94y9x",
+            "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.15.65-hardened1/linux-hardened-5.15.65-hardened1.patch"
         },
-        "sha256": "0l6ylmxhk3lqz2zyqcbyhbfcq1p8i84g0p1d6x0q6yd3dy6d78f6",
-        "version": "5.15.64"
+        "sha256": "150w5bahp78s12gq7n8gdmi1zn44pwv31qnb1nmzkz2d5wwgsi7v",
+        "version": "5.15.65"
     },
     "5.18": {
         "patch": {
