From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] linux/hardened/patches/5.4: 5.4.144-hardened1 -> 5.4.145-hardened1
Date: Wed, 15 Sep 2021 19:07:02 +0000
Message-ID: <138044.patch.9005e546fbcd@nixpkgs.nixlore.dev>
In-Reply-To: <138044@nixpkgs.nixlore.dev>
References: <138044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138044/commits/9005e546fbcd6958212d3ce1ac3914d4dd88d608
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index fa8da77b58bb..804422d45d7e 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -31,8 +31,8 @@
     },
     "5.4": {
         "extra": "-hardened1",
-        "name": "linux-hardened-5.4.144-hardened1.patch",
-        "sha256": "1vm19d5cwxw3l2s4h7sbzrhk60m24nhbjdlpqd1bkbm8x8zcp9f3",
-        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.4.144-hardened1/linux-hardened-5.4.144-hardened1.patch"
+        "name": "linux-hardened-5.4.145-hardened1.patch",
+        "sha256": "0h0phv6pgd93w5cvwa7033wq1g1ff700g8xrjpbra6rkkhjc0x87",
+        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.4.145-hardened1/linux-hardened-5.4.145-hardened1.patch"
     }
 }
