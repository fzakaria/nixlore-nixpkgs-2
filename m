From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/20] raspberrypi-eeprom: 2022-12-07 -> 2022-12-07
Date: Mon, 02 May 2022 19:56:50 +0000
Message-ID: <171308.patch.f6714f73186c@nixpkgs.nixlore.dev>
In-Reply-To: <171308@nixpkgs.nixlore.dev>
References: <171308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171308/commits/f6714f73186c0824b59ba5b4f5696385b54fd0eb
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/raspberrypi-eeprom/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
index 1efb34e7f230..4cdec5eeb1fd 100644
--- a/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
+++ b/pkgs/os-specific/linux/raspberrypi-eeprom/default.nix
@@ -12,7 +12,7 @@
 
 let verinfo = {
   version = "2022-12-07";
-  rev = "6e79e995bbc75c5fdd5305bd7fe029758cfade2f";
+  rev = "36886df55b9c9681f886b7f29039df7a02c3caa2";
   hash = "sha256-/Q9zj/Hn/8S7bF1CN6ZCg705VYU+QUagNr4RNgZl+oA=";
 }; in
 stdenvNoCC.mkDerivation rec {
