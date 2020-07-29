From: "Jan van den Berg" <git@koozz.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] Reordered maintainer entry
Date: Wed, 29 Jul 2020 13:29:59 +0000
Message-ID: <94173.patch.99ccbb66375f@nixpkgs.nixlore.dev>
In-Reply-To: <94173@nixpkgs.nixlore.dev>
References: <94173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94173/commits/99ccbb66375f6aa57dcd647bdb7429284971d752
X-GitHub-Login: koozz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 55aeb12d6e0c..d2b5a1557d87 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4366,6 +4366,12 @@
     githubId = 15692230;
     name = "Muhammad Herdiansyah";
   };
+  koozz = {
+    name = "Jan van den Berg";
+    email = "264371+koozz@users.noreply.github.com";
+    github = "koozz";
+    githubId = 264371;
+  };
   koral = {
     email = "koral@mailoo.org";
     github = "k0ral";
@@ -9257,10 +9263,4 @@
     github = "deifactor";
     githubId = 30192992;
   };
-  koozz = {
-    name = "Jan van den Berg";
-    email = "264372+koozz@users.noreply.github.com";
-    github = "koozz";
-    githubId = 264372;
-  };
 }
