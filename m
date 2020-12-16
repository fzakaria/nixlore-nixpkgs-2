From: "Le Anh Duc" <anhdle14@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] maintainers: add anhdle14
Date: Wed, 16 Dec 2020 13:44:21 +0000
Message-ID: <107028.patch.b5fd71fbcefb@nixpkgs.nixlore.dev>
In-Reply-To: <107028@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028/commits/b5fd71fbcefb10ae26aa1f2f9b3a1dc844f80500
X-GitHub-Login: anhdle14
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 48a69b1bd231..0ccba14ef4a7 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -586,6 +586,16 @@
     githubId = 11699655;
     name = "Stanislas Lange";
   };
+  anhdle14 = {
+    name = "Le Anh Duc";
+    email = "anhdle14@icloud.com";
+    github = "anhdle14";
+    githubId = 9645992;
+    keys = [{
+      longkeyid = "rsa4096/0x0299AFF9ECBB5169";
+      fingerprint = "AA4B 8EC3 F971 D350 482E  4E20 0299 AFF9 ECBB 5169";
+    }];
+  };
   ankhers = {
     email = "me@ankhers.dev";
     github = "ankhers";
