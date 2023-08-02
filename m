From: "Ben Orchard" <thefirstmuffinman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] haskellPackages.refined1: add raehik as maintainer
Date: Wed, 02 Aug 2023 12:20:15 +0000
Message-ID: <246776.patch.f789cae40729@nixpkgs.nixlore.dev>
In-Reply-To: <246776@nixpkgs.nixlore.dev>
References: <246776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246776/commits/f789cae407295bd46a00adeec4b463b416dd942f
X-GitHub-Login: raehik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml          | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 330430801d56..8bc3fc0bf28d 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -353,6 +353,7 @@ package-maintainers:
     - bytepatch
     - heystone
     - refined
+    - refined1
   roberth:
     - arion-compose
     - cabal-pkg-config-version-hook
