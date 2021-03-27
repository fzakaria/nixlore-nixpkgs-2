From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] linux/hardened/patches/5.10: 5.10.19-hardened1 -> 5.10.21-hardened1
Date: Sat, 27 Mar 2021 18:58:10 +0000
Message-ID: <117827.patch.28336d126206@nixpkgs.nixlore.dev>
In-Reply-To: <117827@nixpkgs.nixlore.dev>
References: <117827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117827/commits/28336d126206cace8f846e24d202b3c9a8664ed6
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index ba59ec363321..0ecc9a09f66f 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -13,9 +13,9 @@
     },
     "5.10": {
         "extra": "-hardened1",
-        "name": "linux-hardened-5.10.19-hardened1.patch",
-        "sha256": "0yfw5m5ab0l83j854a5g8vrxkjb3da2hrh6jzvkjsddb4kfwhck8",
-        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.10.19-hardened1/linux-hardened-5.10.19-hardened1.patch"
+        "name": "linux-hardened-5.10.21-hardened1.patch",
+        "sha256": "1c0sdbw8vwrxq2bdhv1xnmp43x1cc3nwd0l77bw3wiq3x76d8sfp",
+        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.10.21-hardened1/linux-hardened-5.10.21-hardened1.patch"
     },
     "5.4": {
         "extra": "-hardened1",
