From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.ekg-core: 0.1.1.7-r2 -> 0.1.1.7-r3
Date: Sat, 26 Aug 2023 02:27:03 +0000
Message-ID: <251501.patch.977e0e42f5bf@nixpkgs.nixlore.dev>
In-Reply-To: <251501@nixpkgs.nixlore.dev>
References: <251501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251501/commits/977e0e42f5bf4528597ff0ff743159be5bd079a2
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index b2ca017da4986..c1eca43b3a8aa 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -91255,9 +91255,9 @@ self: {
      mkDerivation {
        pname = "ekg-core";
        version = "0.1.1.7";
-       sha256 = "04nv6iwzrb63fs97ixb0amj8p6zhabg3ggbrg4nbkq7xjhmkz0a5";
-       revision = "2";
-       editedCabalFile = "05h0jz42s1d3bjcvzbp3dv5rvil4ar244mdqdvzbf60z848ppygl";
+       sha256 = "RYE/K5T94LkseXm9N95S8JuLZFVg9XiSdsOs/Hk02xI=";
+       revision = "3";
+       editedCabalFile = "sv13k6RGswa7qv0btUuLW3H49jiHlTe6ok6GxgyDufw=";
        libraryHaskellDepends = [
          base containers ghc-prim text unordered-containers
        ];
