From: "Nathan van Doorn" <nvd1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] haskellPackages.cyclotomic: mark as unbroken
Date: Fri, 04 Dec 2020 11:23:06 +0000
Message-ID: <105867.patch.b6cb88dd20b7@nixpkgs.nixlore.dev>
In-Reply-To: <105867@nixpkgs.nixlore.dev>
References: <105867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105867/commits/b6cb88dd20b7a808901d1c447c63946052a55944
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 021f54e2a83c..ff485620e5ef 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -4349,7 +4349,6 @@ broken-packages:
   - custom-prelude
   - CV
   - cv-combinators
-  - cyclotomic
   - cypher
   - d-bus
   - d3js
