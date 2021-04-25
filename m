From: "erikbackman" <erikbackman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] (maintainer-list): add myself
Date: Sun, 25 Apr 2021 16:02:46 +0000
Message-ID: <120613.patch.8298d66e4222@nixpkgs.nixlore.dev>
In-Reply-To: <120613@nixpkgs.nixlore.dev>
References: <120613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120613/commits/8298d66e42228e66758733b436339505001b322d
X-GitHub-Login: erikbackman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 1cdd23872a01..aacdb42fedbf 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -3017,6 +3017,12 @@
       fingerprint = "F178 B4B4 6165 6D1B 7C15  B55D 4029 3358 C7B9 326B";
     }];
   };
+  erikbackman = {
+    email = "contact@ebackman.net";
+    github = "erikbackman";
+    githubId = 46724898;
+    name = "Erik Backman";
+  };
   erikryb = {
     email = "erik.rybakken@math.ntnu.no";
     github = "erikryb";
