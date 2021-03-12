From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/61] all-cabal-hashes: update to Hackage at 2021-03-12T19:55:03Z
Date: Fri, 12 Mar 2021 20:27:33 +0000
Message-ID: <116096.patch.e21a77518dcf@nixpkgs.nixlore.dev>
In-Reply-To: <116096@nixpkgs.nixlore.dev>
References: <116096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116096/commits/e21a77518dcfa969ddeac0e6bc915fbbf7e39ee9
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/misc/hackage/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/data/misc/hackage/default.nix b/pkgs/data/misc/hackage/default.nix
index d1d8b91bdacb..2a5448494293 100644
--- a/pkgs/data/misc/hackage/default.nix
+++ b/pkgs/data/misc/hackage/default.nix
@@ -1,6 +1,6 @@
 { fetchurl }:
 
 fetchurl {
-  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/c0fe8e827d5ec71141700f5d5a90a6f6616ecbc5.tar.gz";
-  sha256 = "16is1cipkfiabbh01i247vqfviwzjpfhgf6pkli61wwlhnk0q95s";
+  url = "https://github.com/commercialhaskell/all-cabal-hashes/archive/bab9a536691c2280293100b200064dd3c3b01ddf.tar.gz";
+  sha256 = "0p5p2zvfrq2z2k1p1yvniyg3aif68ihqnif5i2hr0b57a2ymr4a4";
 }
