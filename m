From: "Ben Orchard" <thefirstmuffinman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] haskellPackages.refined: add raehik as maintainer
Date: Wed, 02 Aug 2023 12:20:14 +0000
Message-ID: <246776.patch.0f05762ba71b@nixpkgs.nixlore.dev>
In-Reply-To: <246776@nixpkgs.nixlore.dev>
References: <246776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246776/commits/0f05762ba71bf242ee71a38fc814ef6afb2dc27d
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index d3142bb8496b..330430801d56 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -352,6 +352,7 @@ package-maintainers:
     - binrep
     - bytepatch
     - heystone
+    - refined
   roberth:
     - arion-compose
     - cabal-pkg-config-version-hook
