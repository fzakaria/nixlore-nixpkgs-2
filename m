From: "elikoga" <elikowa@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update link from old nix manual to current stable one
Date: Sun, 08 May 2022 03:21:16 +0000
Message-ID: <172022.patch.04f6a432c45f@nixpkgs.nixlore.dev>
In-Reply-To: <172022@nixpkgs.nixlore.dev>
References: <172022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172022/commits/04f6a432c45f47560680f29595ffffe6a6644821
X-GitHub-Login: elikoga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/rfcs/pull/72
---
 pkgs/stdenv/generic/make-derivation.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/stdenv/generic/make-derivation.nix b/pkgs/stdenv/generic/make-derivation.nix
index 11c0a29ce4f9..88450328ca71 100644
--- a/pkgs/stdenv/generic/make-derivation.nix
+++ b/pkgs/stdenv/generic/make-derivation.nix
@@ -83,7 +83,7 @@ makeOverlayable (overrideAttrs:
 # * https://nixos.org/nixpkgs/manual/#sec-using-stdenv
 #   Details on how to use this mkDerivation function
 #
-# * https://nixos.org/nix/manual/#ssec-derivation
+# * https://nixos.org/manual/nix/stable/expressions/derivations.html#derivations
 #   Explanation about derivations in general
 {
 
