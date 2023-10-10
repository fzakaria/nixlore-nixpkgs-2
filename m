From: "Vaibhav Sagar" <vaibhavsagar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pkgs/top-level/release-haskell.nix: update
Date: Tue, 10 Oct 2023 05:08:38 +0000
Message-ID: <260138.patch.ce43462d8786@nixpkgs.nixlore.dev>
In-Reply-To: <260138@nixpkgs.nixlore.dev>
References: <260138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260138/commits/ce43462d8786e36f6ac2a3ab91ac1068cdd8cef0
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/release-haskell.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/release-haskell.nix b/pkgs/top-level/release-haskell.nix
index e1b950926656..45abdc40b6e6 100644
--- a/pkgs/top-level/release-haskell.nix
+++ b/pkgs/top-level/release-haskell.nix
@@ -73,6 +73,7 @@ let
     ghc947
     ghc962
     ghc963
+    ghc981
   ];
 
   # packagePlatforms applied to `haskell.packages.*`
