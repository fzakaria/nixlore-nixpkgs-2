From: "Crafterzman" <zezetta@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Update pkgs/applications/misc/saladbind/default.nix
Date: Wed, 23 Mar 2022 03:05:50 +0000
Message-ID: <165359.patch.ea11c137dbad@nixpkgs.nixlore.dev>
In-Reply-To: <165359@nixpkgs.nixlore.dev>
References: <165359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165359/commits/ea11c137dbad73c6ebf802d92e192440ea0c1863
X-GitHub-Login: Craftzman7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Vukky <46850780+Vukkyy@users.noreply.github.com>
---
 pkgs/applications/misc/saladbind/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/saladbind/default.nix b/pkgs/applications/misc/saladbind/default.nix
index 493fd5e59e87..7d8f3619df3b 100644
--- a/pkgs/applications/misc/saladbind/default.nix
+++ b/pkgs/applications/misc/saladbind/default.nix
@@ -22,7 +22,7 @@ let
   meta = with lib; {
     name = pname;
     version = version;
-    description = "SaladBind is third party integration for Salad";
+    description = "SaladBind is a third party integration for Salad";
     homepage = "https://github.com/litdevs/saladbind";
   };
 
