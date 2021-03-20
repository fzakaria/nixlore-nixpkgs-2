From: "Maxine Aubrey" <maxeaubrey@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] vala_0_46: 0.46.5 -> 0.46.13
Date: Sat, 20 Mar 2021 09:17:23 +0000
Message-ID: <117015.patch.1ebdc679ee65@nixpkgs.nixlore.dev>
In-Reply-To: <117015@nixpkgs.nixlore.dev>
References: <117015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117015/commits/1ebdc679ee65377a083000aafc3b4a948d451026
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/vala/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/vala/default.nix b/pkgs/development/compilers/vala/default.nix
index 056b3581904d..8f1cd5ec5614 100644
--- a/pkgs/development/compilers/vala/default.nix
+++ b/pkgs/development/compilers/vala/default.nix
@@ -118,8 +118,8 @@ in rec {
   };
 
   vala_0_46 = generic {
-    version = "0.46.5";
-    sha256 = "07fv895sp9wq74b20qig7hic0r4ynrr5pfaqba02r44xb794fy0s";
+    version = "0.46.13";
+    sha256 = "0d7l4vh2xra3q75kw3sy2d9bn5p6s3g3r7j37bdn6ir8l3wp2ivs";
   };
 
   vala_0_48 = generic {
