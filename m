From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] linux/hardened/patches/5.14: 5.14.2-hardened1 -> 5.14.3-hardened1
Date: Wed, 15 Sep 2021 19:07:01 +0000
Message-ID: <138044.patch.0235c1a0ee27@nixpkgs.nixlore.dev>
In-Reply-To: <138044@nixpkgs.nixlore.dev>
References: <138044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138044/commits/0235c1a0ee276f80db268ab14959a24494ae61ac
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index 6401e5ba2c2b..fa8da77b58bb 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -25,9 +25,9 @@
     },
     "5.14": {
         "extra": "-hardened1",
-        "name": "linux-hardened-5.14.2-hardened1.patch",
-        "sha256": "0hcw61bavhyr9v621ajsrl2zgz7kc0z8r7p5kzm37dnlggwl4qh3",
-        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.14.2-hardened1/linux-hardened-5.14.2-hardened1.patch"
+        "name": "linux-hardened-5.14.3-hardened1.patch",
+        "sha256": "0wzcwalx7nzf6zs0mfhlda9i2wfmcm4py8hpfyrb9b1kb30p8rgl",
+        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.14.3-hardened1/linux-hardened-5.14.3-hardened1.patch"
     },
     "5.4": {
         "extra": "-hardened1",
