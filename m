From: "Daniel Ebbert" <daniel@ebbert.nrw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] maintainers: add ebbertd
Date: Fri, 01 Oct 2021 19:39:35 +0000
Message-ID: <140190.patch.9bcab4e72cc4@nixpkgs.nixlore.dev>
In-Reply-To: <140190@nixpkgs.nixlore.dev>
References: <140190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140190/commits/9bcab4e72cc494d6129fa68d48e87f4fbaa4df27
X-GitHub-Login: ebbertd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0326ca7a9824..7ee90ebbfbe1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3039,6 +3039,16 @@
     githubId = 36110478;
     name = "Erik Arvstedt";
   };
+  ebbertd = {
+    email = "daniel@ebbert.nrw";
+    github = "ebbertd";
+    githubId = 20522234;
+    name = "Daniel Ebbert";
+    keys = [{
+      longkeyid = "rsa2048/0x47BC155927CBB9C7";
+      fingerprint = "E765 FCA3 D9BF 7FDB 856E  AD73 47BC 1559 27CB B9C7";
+    }];
+  };
   ebzzry = {
     email = "ebzzry@ebzzry.io";
     github = "ebzzry";
