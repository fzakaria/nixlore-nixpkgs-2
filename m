From: "Chris Montgomery" <chris@cdom.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add @montchr
Date: Wed, 16 Nov 2022 20:48:00 +0000
Message-ID: <201549.patch.bfeb5c1a7d09@nixpkgs.nixlore.dev>
In-Reply-To: <201549@nixpkgs.nixlore.dev>
References: <201549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201549/commits/bfeb5c1a7d091e85e46d7c88bad224e96fb702e7
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6b73c678bc52..d6afd4bb00d1 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9322,6 +9322,15 @@
     githubId = 249317;
     name = "montag451";
   };
+  montchr = {
+    name = "Chris Montgomery";
+    email = "chris@cdom.io";
+    github = "montchr";
+    githubId = 1757914;
+    keys = [{
+      fingerprint = "6460 4147 C434 F65E C306  A21F 135E EDD0 F719 34F3";
+    }];
+  };
   moosingin3space = {
     email = "moosingin3space@gmail.com";
     github = "moosingin3space";
