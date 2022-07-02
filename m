From: "Zoey de Souza Pessanha" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] chore: typo
Date: Sat, 02 Jul 2022 17:47:10 +0000
Message-ID: <179932.patch.0fec9f66c6f0@nixpkgs.nixlore.dev>
In-Reply-To: <179932@nixpkgs.nixlore.dev>
References: <179932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179932/commits/0fec9f66c6f088a384c8a2c515fab2bc919a3cd3
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b8ef8a38cd4a..68381f920dcc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8063,7 +8063,7 @@ with pkgs;
 
   netsniff-ng = callPackage ../tools/networking/netsniff-ng { };
 
-  nixpacks = callPackge ../applications/virtualization/nixpacks { };
+  nixpacks = callPackage ../applications/virtualization/nixpacks { };
 
   nkeys = callPackage ../tools/system/nkeys { };
 
