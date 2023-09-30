From: "Red Flag" <rflg@mailfence.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add rflg
Date: Sat, 30 Sep 2023 09:11:44 +0000
Message-ID: <258167.patch.5b875c2f0576@nixpkgs.nixlore.dev>
In-Reply-To: <258167@nixpkgs.nixlore.dev>
References: <258167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258167/commits/5b875c2f057642d5e1f9586197e902658f40af1f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index e9e8f4363360..d63c36c44d48 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14647,6 +14647,15 @@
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
