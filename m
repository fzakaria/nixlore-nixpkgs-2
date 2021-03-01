From: "Philipp Dargel" <philipp.dargel@neuland.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added chisui as maintainer
Date: Mon, 01 Mar 2021 14:57:17 +0000
Message-ID: <114756.patch.9e40a6b65952@nixpkgs.nixlore.dev>
In-Reply-To: <114756@nixpkgs.nixlore.dev>
References: <114756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114756/commits/9e40a6b659523eebf651212ead6908b3c04f2256
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 7953b58eefae..3c5a1c102c27 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1647,6 +1647,12 @@
     githubId = 3086255;
     name = "Barry Moore II";
   };
+  chisui = {
+    email = "philipp.dargel@neuland-bfi.de";
+    name = "Philipp Dargel";
+    github = "chisui";
+    githubId = 4526429;
+  };
   chkno = {
     email = "chuck@intelligence.org";
     github = "chkno";
