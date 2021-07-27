From: "John Mercouris" <john@mercouris.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/lisp-modules/lisp-packages.nix
Date: Tue, 27 Jul 2021 10:18:23 +0000
Message-ID: <131665.patch.9bda72a898dc@nixpkgs.nixlore.dev>
In-Reply-To: <131665@nixpkgs.nixlore.dev>
References: <131665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131665/commits/9bda72a898dcb2b7066b61dbf6c28328ff101bb8
X-GitHub-Login: jmercouris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/lisp-modules/lisp-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/lisp-modules/lisp-packages.nix b/pkgs/development/lisp-modules/lisp-packages.nix
index b7e050a54982..730b0e15f33c 100644
--- a/pkgs/development/lisp-modules/lisp-packages.nix
+++ b/pkgs/development/lisp-modules/lisp-packages.nix
@@ -194,7 +194,7 @@ let lispPackages = rec {
       owner = "atlas-engineer";
       repo = "nyxt";
       rev = "${version}";
-      sha256 = "sha256:0kzm05swhyb197cjfd3iglf60b997sx7v95yxzyq483jxqbcxm0r";
+      sha256 = "0kzm05swhyb197cjfd3iglf60b997sx7v95yxzyq483jxqbcxm0r";
     };
 
     packageName = "nyxt";
