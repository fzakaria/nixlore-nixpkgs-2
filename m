From: "Ben Orchard" <thefirstmuffinman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] haskellPackages.heystone: add raehik as maintainer
Date: Wed, 02 Aug 2023 12:20:13 +0000
Message-ID: <246776.patch.835e5c958705@nixpkgs.nixlore.dev>
In-Reply-To: <246776@nixpkgs.nixlore.dev>
References: <246776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246776/commits/835e5c9587057fe63347c07659da55e3df34b1e8
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 85e03b48e8b9..d3142bb8496b 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -351,6 +351,7 @@ package-maintainers:
     - generic-data-functions
     - binrep
     - bytepatch
+    - heystone
   roberth:
     - arion-compose
     - cabal-pkg-config-version-hook
