From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/23] haskellPackages: remove QuickCheck_2_14_2 and random_1_2_0 from kiwi maintainer
Date: Fri, 20 Nov 2020 21:52:06 +0000
Message-ID: <104424.patch.69c69dfe9ad0@nixpkgs.nixlore.dev>
In-Reply-To: <104424@nixpkgs.nixlore.dev>
References: <104424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104424/commits/69c69dfe9ad0d7553f7b2726044adc1f6899d854
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index b34826bf309b..a2df3f84670a 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -2701,8 +2701,6 @@ package-maintainers:
     - matterhorn
     - mattermost-api
     - mattermost-api-qc
-    - QuickCheck_2_14_2
-    - random_1_2_0
     - Unique
   psibi:
     - path-pieces
