From: "Christian Luetke Stetzkamp" <christian@lkamp.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.taffybar: Mark as unbroken
Date: Sat, 19 Dec 2020 22:32:07 +0000
Message-ID: <107229.patch.fc824a8e9923@nixpkgs.nixlore.dev>
In-Reply-To: <107229@nixpkgs.nixlore.dev>
References: <107229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107229/commits/fc824a8e99239546ed1a88c7d46b65989e994ea1
X-GitHub-Login: clkamp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 9ffe8dff3450..9b8f7ab27369 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -10394,7 +10394,6 @@ broken-packages:
   - Tablify
   - tabloid
   - tabs
-  - taffybar
   - tag-bits
   - tag-stream
   - tagged-exception-core
