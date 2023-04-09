From: "Jonas Weissensel" <gitlab@jonasweissensel.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Fix trailing whitespace
Date: Sun, 09 Apr 2023 19:17:45 +0000
Message-ID: <225482.patch.a19df47131b3@nixpkgs.nixlore.dev>
In-Reply-To: <225482@nixpkgs.nixlore.dev>
References: <225482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225482/commits/a19df47131b3d9bebe75ae505804f381dc21cfa7
X-GitHub-Login: joWeiss
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e895894f227b..9bae5eaa642b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6408,7 +6408,7 @@ with pkgs;
   cloc = callPackage ../tools/misc/cloc { };
 
   c-lolcat = callPackage ../tools/misc/c-lolcat { };
-  
+
   clolcat = callPackage ../tools/misc/clolcat { };
 
   cloog = callPackage ../development/libraries/cloog {
