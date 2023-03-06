From: "Pierre-Olivier Rey" <pierre-olivier.rey@epita.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add prrlvr
Date: Mon, 06 Mar 2023 21:59:44 +0000
Message-ID: <219895.patch.b6214c95918d@nixpkgs.nixlore.dev>
In-Reply-To: <219895@nixpkgs.nixlore.dev>
References: <219895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219895/commits/b6214c95918d749802256ae7bd1c0a17b44e3774
X-GitHub-Login: prrlvr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 0fdd8716f6cb..a4120eb253c4 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -12074,6 +12074,15 @@
     githubId = 4633847;
     name = "Ben Hamlin";
   };
+  prrlvr = {
+    email = "po@prrlvr.fr";
+    github = "prrlvr";
+    githubId = 33699501;
+    name = "Pierre-Olivier Rey";
+    keys = [{
+      fingerprint = "40A0 78FD 297B 0AC1 E6D8  A119 4D38 49D9 9555 1307";
+    }];
+  };
   prusnak = {
     email = "pavol@rusnak.io";
     github = "prusnak";
