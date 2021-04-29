From: "Patrick Hilhorst" <git@hilhorst.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] maintainers/teams: fix typo in gcc
Date: Thu, 29 Apr 2021 08:07:44 +0000
Message-ID: <121135.patch.4b1fa9e8476c@nixpkgs.nixlore.dev>
In-Reply-To: <121135@nixpkgs.nixlore.dev>
References: <121135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121135/commits/4b1fa9e8476ce8a16d9eb98495ba0a878ad757c6
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Henri Menke <henri@henrimenke.de>
---
 maintainers/team-list.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/maintainers/team-list.nix b/maintainers/team-list.nix
index eb2199f13f5e..75c2605a22f8 100644
--- a/maintainers/team-list.nix
+++ b/maintainers/team-list.nix
@@ -83,7 +83,7 @@ with lib.maintainers; {
       synthetica
       vcunat
     ];
-    scope = "Maitain GCC (GNU Compiler Collection) compilers";
+    scope = "Maintain GCC (GNU Compiler Collection) compilers";
   };
 
   golang = {
