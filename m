From: "bezmuth" <benkel97@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 62/68] ocamlPackages.integers_stubs_js: remove trailing whitespace
Date: Mon, 01 Aug 2022 01:27:03 +0000
Message-ID: <184394.patch.64ca93339b8a@nixpkgs.nixlore.dev>
In-Reply-To: <184394@nixpkgs.nixlore.dev>
References: <184394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184394/commits/64ca93339b8ae0b9d0b564c80151e1d01bf8b9b4
X-GitHub-Login: bezmuth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/integers_stubs_js/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
index 4624628ae220..fc06efae7e04 100644
--- a/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
+++ b/pkgs/development/ocaml-modules/integers_stubs_js/default.nix
@@ -6,7 +6,7 @@
 buildDunePackage rec {
   pname = "integers_stubs_js";
   version = "1.0";
-  
+
   minimalOCamlVersion = "4.08";
 
   src = fetchFromGitHub {
