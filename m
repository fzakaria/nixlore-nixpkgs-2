From: "jacksmithinsulander" <666.jack.smith@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] tryingg
Date: Mon, 19 Jun 2023 13:05:08 +0000
Message-ID: <238578.patch.1479bc6f0d9c@nixpkgs.nixlore.dev>
In-Reply-To: <238578@nixpkgs.nixlore.dev>
References: <238578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238578/commits/1479bc6f0d9c72e34dee3d4582bb58aa580e2659
X-GitHub-Login: jacksmithinsulander
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/zenroom/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/zenroom/default.nix b/pkgs/development/interpreters/zenroom/default.nix
index 0934857f5b32..d0a46490a44d 100644
--- a/pkgs/development/interpreters/zenroom/default.nix
+++ b/pkgs/development/interpreters/zenroom/default.nix
@@ -1,4 +1,5 @@
-{ lib
+{ 
+  lib
   , stdenv
   , fetchurl
 }:
