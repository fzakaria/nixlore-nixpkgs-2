From: "kraem" <ebrin.ronnie@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] linux/hardened/patches/5.4: 5.4.88.a -> 5.4.89.a
Date: Tue, 12 Jan 2021 22:08:08 +0000
Message-ID: <109231.patch.dca618479557@nixpkgs.nixlore.dev>
In-Reply-To: <109231@nixpkgs.nixlore.dev>
References: <109231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109231/commits/dca61847955798252149366bee76601b09cf47db
X-GitHub-Login: kraem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index d3f16ee14b76..83d01bbb6b62 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -19,9 +19,9 @@
     },
     "5.4": {
         "extra": ".a",
-        "name": "linux-hardened-5.4.88.a.patch",
-        "sha256": "0fz44izfmcsj205l7hjmkp78f5isy96fcjsz2bvrpb4x3h98bm5i",
-        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.4.88.a/linux-hardened-5.4.88.a.patch"
+        "name": "linux-hardened-5.4.89.a.patch",
+        "sha256": "1rbk8j8f31j8jjb7p29q3sv538jjlrc9mgxrac4pga11dmxzgahk",
+        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.4.89.a/linux-hardened-5.4.89.a.patch"
     },
     "5.9": {
         "extra": "",
