From: "Red Flag" <rflg@mailfence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add rflg
Date: Mon, 02 Oct 2023 05:21:00 +0000
Message-ID: <258522.patch.1003573853c2@nixpkgs.nixlore.dev>
In-Reply-To: <258522@nixpkgs.nixlore.dev>
References: <258522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258522/commits/1003573853c232c0a28fe96217354220f9a2c63b
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 4b680bffe5bd..6726825db100 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14665,6 +14665,15 @@
     githubId = 165283;
     name = "Alexey Kutepov";
   };
+  rflg = {
+    email = "rflg@mailfence.com";
+    github = "rf1g";
+    githubId = 145844138;
+    name = "Red Flag";
+    keys = [{
+      fingerprint = "D4B7 668A 816D A4DB 97F9  0932 A127 586A B6B7 6CE3";
+    }];
+  };
   rgnns = {
     email = "jglievano@gmail.com";
     github = "rgnns";
