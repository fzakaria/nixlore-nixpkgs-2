From: "TredwellGit" <tredwell@tutanota.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] linux/hardened/patches/5.14: 5.14.2-hardened1 -> 5.14.4-hardened1
Date: Thu, 16 Sep 2021 16:18:32 +0000
Message-ID: <138162.patch.fbc340ce507d@nixpkgs.nixlore.dev>
In-Reply-To: <138162@nixpkgs.nixlore.dev>
References: <138162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138162/commits/fbc340ce507dd4898c84a394ad4c205308409986
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 60b711316445f580345d815cfd04be592b136b8a)
---
 pkgs/os-specific/linux/kernel/hardened/patches.json | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel/hardened/patches.json b/pkgs/os-specific/linux/kernel/hardened/patches.json
index c8cd302ea467..eeea87d50711 100644
--- a/pkgs/os-specific/linux/kernel/hardened/patches.json
+++ b/pkgs/os-specific/linux/kernel/hardened/patches.json
@@ -25,9 +25,9 @@
     },
     "5.14": {
         "extra": "-hardened1",
-        "name": "linux-hardened-5.14.2-hardened1.patch",
-        "sha256": "0hcw61bavhyr9v621ajsrl2zgz7kc0z8r7p5kzm37dnlggwl4qh3",
-        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.14.2-hardened1/linux-hardened-5.14.2-hardened1.patch"
+        "name": "linux-hardened-5.14.4-hardened1.patch",
+        "sha256": "05izlhlbh867cjxsag4hr9x18zhqnh9mkj3abx9rpqg6fm6qqis6",
+        "url": "https://github.com/anthraxx/linux-hardened/releases/download/5.14.4-hardened1/linux-hardened-5.14.4-hardened1.patch"
     },
     "5.4": {
         "extra": "-hardened1",
