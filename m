From: "critbase" <12738442+critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] add critbase to maintainer-list.nix
Date: Fri, 30 Jul 2021 21:56:14 +0000
Message-ID: <132174.patch.b79c20938ed0@nixpkgs.nixlore.dev>
In-Reply-To: <132174@nixpkgs.nixlore.dev>
References: <132174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132174/commits/b79c20938ed09691243795944270de778f604d94
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 89c506688a77..e306b876e4a9 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -1969,6 +1969,12 @@
     githubId = 1222362;
     name = "Matías Lang";
   };
+  critbase = {
+    name = "critbase";
+    email = "12738442+critbase@users.noreply.github.com";
+    github = "critbase";
+    githubId = 12738442;
+  };
   CRTified = {
     email = "carl.schneider+nixos@rub.de";
     github = "CRTified";
