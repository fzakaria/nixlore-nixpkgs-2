From: "Peter Pentchev" <roam@ringlet.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] Add myself to the maintainers list
Date: Sat, 22 Oct 2022 23:02:08 +0000
Message-ID: <197288.patch.1a3cad0dbaf0@nixpkgs.nixlore.dev>
In-Reply-To: <197288@nixpkgs.nixlore.dev>
References: <197288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197288/commits/1a3cad0dbaf09de84aea115c6f3f95496805da5d
X-GitHub-Login: ppentchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 5f02e3ba495e..bebeb4c0fd57 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12655,6 +12655,15 @@
     github = "ppenguin";
     githubId = 17690377;
   };
+  ppentchev = {
+    name = "Peter Pentchev";
+    email = "roam@ringlet.net";
+    github = "ppentchev";
+    githubId = 453114;
+    keys = [{
+      fingerprint = "2EE7 A7A5 17FC 124C F115  C354 651E EFB0 2527 DF13";
+    }];
+  };
   ppom = {
     name = "ppom";
     email = "ppom@ecomail.fr";
