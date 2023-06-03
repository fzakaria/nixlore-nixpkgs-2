From: "Henning Thielemann" <git@henning-thielemann.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell-modules/maintainers: coinor-clp, linear-programming, comfort-blas
Date: Sat, 03 Jun 2023 05:58:13 +0000
Message-ID: <235707.patch.356ea7c82346@nixpkgs.nixlore.dev>
In-Reply-To: <235707@nixpkgs.nixlore.dev>
References: <235707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235707/commits/356ea7c823464e1784a3adbd09bb7d16a61d6393
X-GitHub-Login: amigalemming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-hackage2nix/main.yaml        | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
index 839a73fbebce..d95c5af8db03 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
@@ -459,6 +459,7 @@ package-maintainers:
     - calendar-recycling
     - checksum
     - check-pvp
+    - coinor-clp
     - combinatorial
     - comfort-graph
     - comfort-array
@@ -490,6 +491,7 @@ package-maintainers:
     - jack
     - latex
     - lazyio
+    - linear-programming
     - markov-chain
     - midi
     - midi-alsa
@@ -548,6 +550,7 @@ package-maintainers:
     - netlib-comfort-array
     - blas-comfort-array
     - lapack-comfort-array
+    - comfort-blas
     - lapack
     - lapack-hmatrix
     - hmm-lapack
