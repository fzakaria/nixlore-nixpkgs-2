From: "Adrian Groh" <adrian.groh@t-online.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add gobidev
Date: Wed, 14 Jun 2023 20:14:16 +0000
Message-ID: <237819.patch.46e39be44e92@nixpkgs.nixlore.dev>
In-Reply-To: <237819@nixpkgs.nixlore.dev>
References: <237819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237819/commits/46e39be44e92159f191433057a508ab63bdf3b5a
X-GitHub-Login: Gobidev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit adds myself as a maintainer
---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 76a8fcfcb18d..506c2c4d63d8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -5916,6 +5916,15 @@
     githubId = 25820499;
     name = "Roman Kretschmer";
   };
+  gobidev = {
+    email = "adrian.groh@t-online.de";
+    github = "Gobidev";
+    githubId = 50576978;
+    name = "Adrian Groh";
+    keys = [{
+      fingerprint = "62BD BF30 83E9 7076 9665 B60B 3AA3 153E 98B0 D771";
+    }];
+  };
   goertzenator = {
     email = "daniel.goertzen@gmail.com";
     github = "goertzenator";
