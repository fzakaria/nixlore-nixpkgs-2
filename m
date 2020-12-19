From: "Lein Matsumaru" <appleprincess@appleprincess.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add applePrincess
Date: Sat, 19 Dec 2020 06:50:34 +0000
Message-ID: <107190.patch.50ab490bdb7f@nixpkgs.nixlore.dev>
In-Reply-To: <107190@nixpkgs.nixlore.dev>
References: <107190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107190/commits/50ab490bdb7fc70f2b5b04349ae1c02b2d443a92
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b0babe8da74c..751a2604fb0a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -686,6 +686,16 @@
     githubId = 1078530;
     name = "Alexandre Peyroux";
   };
+  applePrincess = {
+    email = "appleprincess@appleprincess.io";
+    github = "applePrincess";
+    githubId = 17154507;
+    name = "Lein Matsumaru";
+    keys = [{
+      longkeyid = "rsa4096/0xAAA50652F0479205";
+      fingerprint = "BF8B F725 DA30 E53E 7F11  4ED8 AAA5 0652 F047 9205";
+   }];
+  };
   ar1a = {
     email = "aria@ar1as.space";
     github = "ar1a";
