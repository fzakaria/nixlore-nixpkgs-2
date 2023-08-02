From: "Ben Orchard" <thefirstmuffinman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] haskellPackages.flatparse: add raehik as maintainer
Date: Wed, 02 Aug 2023 12:20:16 +0000
Message-ID: <246776.patch.da718d171b75@nixpkgs.nixlore.dev>
In-Reply-To: <246776@nixpkgs.nixlore.dev>
References: <246776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246776/commits/da718d171b7503ffdc4aad86390fa167c018ec70
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 8bc3fc0bf28d..f94d5fbc8f6a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -354,6 +354,7 @@ package-maintainers:
     - heystone
     - refined
     - refined1
+    - flatparse
   roberth:
     - arion-compose
     - cabal-pkg-config-version-hook
