From: "Joscha" <joscha@plugh.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] vscode-extensions.dart-code.flutter: 3.50.0 -> 3.61.20230301
Date: Sun, 26 Mar 2023 22:12:45 +0000
Message-ID: <223308.patch.7cdad93b8e59@nixpkgs.nixlore.dev>
In-Reply-To: <223308@nixpkgs.nixlore.dev>
References: <223308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223308/commits/7cdad93b8e591aa76a2d3d34351ac8a67dc700a5
X-GitHub-Login: Garmelon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 53ddd08806dd..7c65f129f438 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -751,8 +751,8 @@ let
         mktplcRef = {
           name = "flutter";
           publisher = "dart-code";
-          version = "3.50.0";
-          sha256 = "sha256-2Mi0BWXfO73BBIZIRJMaQyml+jXBI9d7By+vx9Rg+pE=";
+          version = "3.61.20230301";
+          sha256 = "sha256-t4AfFgxVCl15YOz7NTULvNUcyuiQilEP6jPK4zMAAmc=";
         };
 
         meta.license = lib.licenses.mit;
