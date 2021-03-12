From: =?utf-8?q?K=C3=A9vin_Unger?= <kevin.unger@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] cockatrice: 2.8.0 -> 2.8.1-beta
Date: Fri, 12 Mar 2021 20:54:05 +0000
Message-ID: <116100.patch.fd381f30fa64@nixpkgs.nixlore.dev>
In-Reply-To: <116100@nixpkgs.nixlore.dev>
References: <116100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116100/commits/fd381f30fa64648fe97a853a6191d0a4172d634d
X-GitHub-Login: kevung
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/cockatrice/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/cockatrice/default.nix b/pkgs/games/cockatrice/default.nix
index 282d2e920b51..8f9288f807cc 100644
--- a/pkgs/games/cockatrice/default.nix
+++ b/pkgs/games/cockatrice/default.nix
@@ -10,7 +10,7 @@ mkDerivation rec {
     owner = "Cockatrice";
     repo = "Cockatrice";
     rev = version;
-    sha256 = "0q8ffcklb2b7hcqhy3d2f9kz9aw22pp04pc9y4sslyqmf17pwnz9";
+    sha256 = "0g1d7zq4lh4jf08mvvgp6m2r2gdvy4y1mhf46c0s8607h2l8vavh";
   };
 
   buildInputs = [
