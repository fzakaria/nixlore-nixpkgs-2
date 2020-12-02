From: "Nathan van Doorn" <nvd1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] haskellPackages.cyclotomic: mark as unbroken
Date: Wed, 02 Dec 2020 12:12:09 +0000
Message-ID: <105690.patch.c33412e9b8f5@nixpkgs.nixlore.dev>
In-Reply-To: <105690@nixpkgs.nixlore.dev>
References: <105690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105690/commits/c33412e9b8f55caee7c899aee14fc1b692a74962
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 2cd19c5ddd1c..3b69216dc851 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -4342,7 +4342,6 @@ broken-packages:
   - custom-prelude
   - CV
   - cv-combinators
-  - cyclotomic
   - cypher
   - d-bus
   - d3js
