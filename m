From: "SubhrajyotiSen" <subhrajyoti12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add new line
Date: Sat, 14 Jan 2023 20:24:52 +0000
Message-ID: <210755.patch.ee57fe5e40d8@nixpkgs.nixlore.dev>
In-Reply-To: <210755@nixpkgs.nixlore.dev>
References: <210755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210755/commits/ee57fe5e40d8c7040bebe24bbb5036697428632c
X-GitHub-Login: SubhrajyotiSen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/detekt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/detekt/default.nix b/pkgs/development/tools/detekt/default.nix
index 393e425aa36d..5d5617559ae0 100644
--- a/pkgs/development/tools/detekt/default.nix
+++ b/pkgs/development/tools/detekt/default.nix
@@ -37,4 +37,4 @@ stdenv.mkDerivation rec {
     changelog = "https://github.com/detekt/detekt/releases";
     maintainers = with maintainers; [ SubhrajyotiSen ];
   };
-}
\ No newline at end of file
+}
