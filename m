From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fmt: 7.1.3 -> 8.0.0
Date: Tue, 22 Jun 2021 03:05:46 +0000
Message-ID: <127742.patch.f02c5cb31ecd@nixpkgs.nixlore.dev>
In-Reply-To: <127742@nixpkgs.nixlore.dev>
References: <127742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127742/commits/f02c5cb31ecdc26db465d0e188cc20456cec97dd
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/fmt/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/fmt/default.nix b/pkgs/development/libraries/fmt/default.nix
index 474c990d5177..76717fdb8e6e 100644
--- a/pkgs/development/libraries/fmt/default.nix
+++ b/pkgs/development/libraries/fmt/default.nix
@@ -44,7 +44,7 @@ let
 in
 {
   fmt_7 = generic {
-    version = "7.1.3";
-    sha256 = "08hyv73qp2ndbs0isk8pspsphdzz5qh8czl3wgyxy3mmif9xdg29";
+    version = "8.0.0";
+    sha256 = "sha256-Ek8MC/B66Eu23xhnrb21Ozg36Uq7Yfzke8PqJlxz2fo=";
   };
 }
