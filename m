From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] shards: 0.14.0 -> 0.14.1
Date: Fri, 19 Mar 2021 22:17:51 +0000
Message-ID: <116981.patch.d93f5723d54b@nixpkgs.nixlore.dev>
In-Reply-To: <116981@nixpkgs.nixlore.dev>
References: <116981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116981/commits/d93f5723d54b3c1e85b17e9ded0a47742675be53
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/shards/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/build-managers/shards/default.nix b/pkgs/development/tools/build-managers/shards/default.nix
index 0f4ea722d966..16b2967e632d 100644
--- a/pkgs/development/tools/build-managers/shards/default.nix
+++ b/pkgs/development/tools/build-managers/shards/default.nix
@@ -44,8 +44,8 @@ rec {
   };
 
   shards_0_14 = generic {
-    version = "0.14.0";
-    sha256 = "sha256-HEyGXoGkQvLrk672/ekmBxnR1eRM//GwRPd/19LM8Wo=";
+    version = "0.14.1";
+    sha256 = "sha256-/C6whh5RbTBkFWqpn0GqyVe0opbrklm8xPv5MIG99VU=";
     crystal = crystal_0_36;
   };
 
