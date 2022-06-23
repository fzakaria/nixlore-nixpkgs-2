From: "Kirill A. Korinsky" <kirill@korins.ky>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maintainers: add catap
Date: Thu, 23 Jun 2022 23:13:34 +0000
Message-ID: <178813.patch.f4aa10f82aec@nixpkgs.nixlore.dev>
In-Reply-To: <178813@nixpkgs.nixlore.dev>
References: <178813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178813/commits/f4aa10f82aec3727abf5c61347697f5f80113003
X-GitHub-Login: catap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 3393fa320d97..39d331be10a3 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -2031,6 +2031,12 @@
     githubId = 1945;
     name = "Casey Rodarmor";
   };
+  catap = {
+    email = "kirill@korins.ky";
+    github = "catap";
+    githubId = 37775;
+    name = "Kirill A. Korinsky";
+  };
   catern = {
     email = "sbaugh@catern.com";
     github = "catern";
