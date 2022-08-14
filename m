From: "Marin" <supermarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] update sha256
Date: Sun, 14 Aug 2022 01:03:59 +0000
Message-ID: <186552.patch.d8d34808a6c9@nixpkgs.nixlore.dev>
In-Reply-To: <186552@nixpkgs.nixlore.dev>
References: <186552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186552/commits/d8d34808a6c9acd8faf57df426312eac2b902c54
X-GitHub-Login: supermarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/kitty-themes/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/kitty-themes/default.nix b/pkgs/misc/kitty-themes/default.nix
index 07bfe8845529..1fe79d0ade74 100644
--- a/pkgs/misc/kitty-themes/default.nix
+++ b/pkgs/misc/kitty-themes/default.nix
@@ -8,7 +8,7 @@ stdenv.mkDerivation rec {
     owner = "kovidgoyal";
     repo = pname;
     rev = "72cf0dc4338ab1ad85f5ed93fdb13318916cae14";
-    sha256 = "/JCLty73YHsTkNxZP6EwhhoiHi2HjtyMZphAPhHe5h0=";
+    sha256 = "d9mO2YqA7WD2dTPsmNeQg2dUR/iv2T/l7yxrt6WKX60=";
   };
 
   installPhase = ''
