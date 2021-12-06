From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dconf2nix: 0.0.8 -> 0.0.8
Date: Mon, 06 Dec 2021 02:51:10 +0000
Message-ID: <148830.patch.cef375eb98d6@nixpkgs.nixlore.dev>
In-Reply-To: <148830@nixpkgs.nixlore.dev>
References: <148830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148830/commits/cef375eb98d6b24cd8e4f278200eed493b0cf974
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix b/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix
index 3ebbc9b03396..bf92244ca543 100644
--- a/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix
+++ b/pkgs/development/tools/haskell/dconf2nix/dconf2nix.nix
@@ -6,8 +6,8 @@ mkDerivation {
   version = "0.0.8";
   src = fetchgit {
     url = "https://github.com/gvolpe/dconf2nix.git";
-    sha256 = "19jk3p0ys3lbqk21lm37a7alkg2vhnmkvcffjqfxrw8p4737hxid";
-    rev = "6bf3d7d4ca9f553a9e1ba4a70a65640114d230b2";
+    sha256 = "0svckx9xwfz0idy7wav0hmh5n0vnc63dysg46w7mpm8r7rdxxk8q";
+    rev = "7aea3b548f446702897c04cb6766448ca31b609b";
     fetchSubmodules = true;
   };
   isLibrary = true;
