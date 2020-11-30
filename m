From: "Nicholas von Klitzing" <nicholas.v.klitzing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/10] Added myself as a maintainer
Date: Mon, 30 Nov 2020 21:28:49 +0000
Message-ID: <105496.patch.31aae9572797@nixpkgs.nixlore.dev>
In-Reply-To: <105496@nixpkgs.nixlore.dev>
References: <105496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105496/commits/31aae9572797995c01ccb3b37a70b2967ada3709
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 9ac1350ad4b6..13c6bcd96ab8 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -64,6 +64,12 @@
     githubId = 791309;
     name = "Jan Hrnko";
   };
+  _3699n = {
+    email = "nicholas@nvk.pm";
+    github = "3699n";
+    githubId = 7414843;
+    name = "Nicholas von Klitzing";
+  };
   a1russell = {
     email = "adamlr6+pub@gmail.com";
     github = "a1russell";
