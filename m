From: "Marin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] update version
Date: Sun, 14 Aug 2022 01:04:00 +0000
Message-ID: <186552.patch.5275d60f6ff0@nixpkgs.nixlore.dev>
In-Reply-To: <186552@nixpkgs.nixlore.dev>
References: <186552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186552/commits/5275d60f6ff0bea27b6bb4fded1beb239f73965a
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/kitty-themes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/kitty-themes/default.nix b/pkgs/misc/kitty-themes/default.nix
index 1fe79d0ade74..ad6cdf9bfa64 100644
--- a/pkgs/misc/kitty-themes/default.nix
+++ b/pkgs/misc/kitty-themes/default.nix
@@ -2,7 +2,7 @@
 
 stdenv.mkDerivation rec {
   pname = "kitty-themes";
-  version = "unstable-2022-05-04";
+  version = "unstable-2022-08-11";
 
   src = fetchFromGitHub {
     owner = "kovidgoyal";
