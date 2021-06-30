From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] remove new line
Date: Wed, 30 Jun 2021 17:58:10 +0000
Message-ID: <128798.patch.abf071d84191@nixpkgs.nixlore.dev>
In-Reply-To: <128798@nixpkgs.nixlore.dev>
References: <128798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128798/commits/abf071d84191321b69d8e9c786002bd1f75c9727
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/checkra1n/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/mobile/checkra1n/default.nix b/pkgs/development/mobile/checkra1n/default.nix
index 5c59bb198bbe..110bb187f61c 100644
--- a/pkgs/development/mobile/checkra1n/default.nix
+++ b/pkgs/development/mobile/checkra1n/default.nix
@@ -24,4 +24,3 @@ stdenv.mkDerivation rec {
     platforms = platforms.linux;
   };
 }
-
