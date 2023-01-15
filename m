From: "Elian Doran" <contact@eliandoran.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.piousdeer.adwaita-theme: 1.0.8 -> 1.1.0
Date: Sun, 15 Jan 2023 14:44:21 +0000
Message-ID: <210924.patch.f16bdcc60b6f@nixpkgs.nixlore.dev>
In-Reply-To: <210924@nixpkgs.nixlore.dev>
References: <210924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210924/commits/f16bdcc60b6feafc7ee94f86e2c773d359619c22
X-GitHub-Login: eliandoran
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 871a4c6c9995..ea6206bf39af 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2229,8 +2229,8 @@ let
         mktplcRef = {
           name = "adwaita-theme";
           publisher = "piousdeer";
-          version = "1.0.8";
-          sha256 = "XyzxiwKQGDUIXp6rnt1BmPzfpd1WrG8HnEqYEOJV6P8=";
+          version = "1.1.0";
+          sha256 = "sha256-tKpKLUcc33YrgDS95PJu22ngxhwjqeVMC1Mhhy+IPGE=";
         };
         meta = with lib; {
           description = "Theme for the GNOME desktop";
