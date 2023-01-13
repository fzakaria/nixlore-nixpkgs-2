From: "joan puteri" <joanathie@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trailing whitespace
Date: Fri, 13 Jan 2023 06:59:52 +0000
Message-ID: <210491.patch.d0e9bd3a3677@nixpkgs.nixlore.dev>
In-Reply-To: <210491@nixpkgs.nixlore.dev>
References: <210491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210491/commits/d0e9bd3a36772cc5a223ef92a857d7deaf0ba7b6
X-GitHub-Login: jovalie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a226fc1711ae..d9d4281d8ea2 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19396,7 +19396,7 @@ with pkgs;
 
   funambol = callPackage ../development/libraries/funambol { };
 
-  gaiad = callPackage ../applications/blockchains/gaiad { } ; 
+  gaiad = callPackage ../applications/blockchains/gaiad { } ;
 
   galer = callPackage ../tools/security/galer { };
 
