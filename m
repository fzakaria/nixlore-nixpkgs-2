From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] maintainers: remove leleuvilela
Date: Sat, 12 Dec 2026 19:02:02 +0000
Message-ID: <601477.patch.dba9ae854c61@nixpkgs.nixlore.dev>
In-Reply-To: <601477@nixpkgs.nixlore.dev>
References: <601477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601477/commits/dba9ae854c61b84fbd703d47f6ea5063b8ca4a7d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not an org member, and apparently inactive.

(cherry picked from commit e5bd94a27d7fd8b07e350a4eea3b7876921a9af3)
---
 maintainers/maintainer-list.nix            | 6 ------
 pkgs/by-name/mi/microsoft-edge/package.nix | 1 -
 2 files changed, 7 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 08850f2b6be5..69e66ceb7c44 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -16733,12 +16733,6 @@
     githubId = 567634;
     name = "Daniel Kuehn";
   };
-  leleuvilela = {
-    email = "viniciusvilela19@gmail.com";
-    github = "leleuvilela";
-    githubId = 19839085;
-    name = "Vinicius Vilela";
-  };
   lelgenio = {
     email = "lelgenio@lelgenio.com";
     github = "lelgenio";
diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index 4b9856c8f8c8..d47e7adbd209 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -350,7 +350,6 @@ let
       cholli
       ulrikstrid
       maeve-oake
-      leleuvilela
       jonhermansen
       iedame
     ];
