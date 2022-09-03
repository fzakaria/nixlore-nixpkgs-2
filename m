From: "cafkafk" <christinaafk@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Added cafkafk to maintainer-list.nix
Date: Sat, 03 Sep 2022 13:51:42 +0000
Message-ID: <189605.patch.e88044b70f1d@nixpkgs.nixlore.dev>
In-Reply-To: <189605@nixpkgs.nixlore.dev>
References: <189605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189605/commits/e88044b70f1db236d4faf09e9279da7df7923e6e
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3efd6efcefaa..68af36d83bed 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -15146,4 +15146,14 @@
       fingerprint = "4384 B8E1 299F C028 1641  7B8F EC30 EFBE FA7E 84A4";
     }];
   };
+  cafkafk = {
+    email = "cafkafk@cafkafk.com"
+    matrix = "@cafkafk:matrix.cafkafk.com";
+    name = "Christina Sørensen";
+    github = "cafkafk";
+    githubId = 89321978;
+    keys [{
+      fingerprint = "7B9E E848 D074 AE03 7A0C  651A 8ED4 DEF7 375A 30C8";
+    }];
+  };
 }
