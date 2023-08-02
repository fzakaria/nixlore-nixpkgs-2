From: "Ben Orchard" <thefirstmuffinman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] haskellPackages.generic-data-functions: add raehik as maintainer
Date: Wed, 02 Aug 2023 12:20:12 +0000
Message-ID: <246776.patch.3d3f25e54aa9@nixpkgs.nixlore.dev>
In-Reply-To: <246776@nixpkgs.nixlore.dev>
References: <246776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246776/commits/3d3f25e54aa9a06e6c49fe9b366ab350e17ce028
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 8a2f915405b2..85e03b48e8b9 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -348,6 +348,7 @@ package-maintainers:
     - shakespeare
   raehik:
     - strongweak
+    - generic-data-functions
     - binrep
     - bytepatch
   roberth:
