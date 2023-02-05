From: "MaximilianGaedig" <mg@maximiliangaedig.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Remove whitespace part 2
Date: Sun, 05 Feb 2023 13:36:30 +0000
Message-ID: <214747.patch.4eda841e14b7@nixpkgs.nixlore.dev>
In-Reply-To: <214747@nixpkgs.nixlore.dev>
References: <214747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214747/commits/4eda841e14b74af8afd84846ce142134a14b7cb3
X-GitHub-Login: MaximilianGaedig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 30fc7ae47511..1f41626452e5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -27465,7 +27465,7 @@ with pkgs;
   };
 
   nonicons = callPackage ../data/fonts/nonicons { };
- 
+
   nordic = callPackage ../data/themes/nordic { };
 
   nordzy-cursor-theme = callPackage ../data/icons/nordzy-cursor-theme { };
