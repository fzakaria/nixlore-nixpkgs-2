From: "Cobalt" <cobalt@cobalt.rocks>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] fix: sort the maintainers list
Date: Sat, 01 Jul 2023 23:45:15 +0000
Message-ID: <240990.patch.6f8c26c4dc9b@nixpkgs.nixlore.dev>
In-Reply-To: <240990@nixpkgs.nixlore.dev>
References: <240990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240990/commits/6f8c26c4dc9b5011370ad8dd53a129894f08bd75
X-GitHub-Login: Chaostheorie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 72cc8a61faf5..b705f0cb6033 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3127,13 +3127,6 @@
     githubId = 718298;
     name = "Michael Livshin";
   };
-  CobaltCause = {
-    name = "Charles Hall";
-    email = "charles@computer.surgery";
-    github = "CobaltCause";
-    githubId = 7003738;
-    matrix = "@charles:computer.surgery";
-  };
   cobalt = {
     name = "Cobalt";
 
@@ -3144,6 +3137,13 @@
       fingerprint = "6F56 756B C71F EF26 941F  B9DA 1184 0F5F 47F3 CE96";
     }];
   };
+  CobaltCause = {
+    name = "Charles Hall";
+    email = "charles@computer.surgery";
+    github = "CobaltCause";
+    githubId = 7003738;
+    matrix = "@charles:computer.surgery";
+  };
   cobbal = {
     email = "andrew.cobb@gmail.com";
     github = "cobbal";
