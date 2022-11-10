From: "DavidCromp" <davidcrompton1192@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] Clean whitespace
Date: Thu, 10 Nov 2022 22:39:20 +0000
Message-ID: <200597.patch.7ca5c500dd8c@nixpkgs.nixlore.dev>
In-Reply-To: <200597@nixpkgs.nixlore.dev>
References: <200597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200597/commits/7ca5c500dd8c10d3d3827b350ce1d9f7032d1cd7
X-GitHub-Login: CyborgPotato
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Azat Bahawi <azat+github@bahawi.net>
---
 pkgs/development/tools/tic80/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/tic80/default.nix b/pkgs/development/tools/tic80/default.nix
index 883a181fd046..469cda214149 100644
--- a/pkgs/development/tools/tic80/default.nix
+++ b/pkgs/development/tools/tic80/default.nix
@@ -15,7 +15,6 @@
 
 stdenv.mkDerivation rec {
   pname = "tic-80";
-
   version = "1.0.2164";
 
   nativeBuildInputs = [
