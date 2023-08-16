From: "AsciiMoth" <ascii@moth.contact>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add asciimoth
Date: Wed, 16 Aug 2023 13:15:26 +0000
Message-ID: <249537.patch.ec21684b051d@nixpkgs.nixlore.dev>
In-Reply-To: <249537@nixpkgs.nixlore.dev>
References: <249537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249537/commits/ec21684b051d5f770eefce469cf1754f673a498c
X-GitHub-Login: asciimoth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index dbb6b7f71535..3cd13604aa40 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1466,6 +1466,15 @@
     githubId = 1482768;
     name = "Benjamin Asbach";
   };
+  asciimoth = {
+    name = "Andrew";
+    email = "ascii@moth.contact";
+    github = "asciimoth";
+    githubId = 91414737;
+    keys = [{
+      fingerprint = "C5C8 4658 CCFD 7E8E 71DE  E933 AF3A E54F C3A3 5C9F";
+    }];
+  };
   ashalkhakov = {
     email = "artyom.shalkhakov@gmail.com";
     github = "ashalkhakov";
