From: "ryoku-cha" <s.schiffmann@ryokucha.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jnoortheen.nix-ide: 0.1.23 -> 0.2.1
Date: Thu, 27 Oct 2022 05:25:06 +0000
Message-ID: <198007.patch.24f3a12f3f04@nixpkgs.nixlore.dev>
In-Reply-To: <198007@nixpkgs.nixlore.dev>
References: <198007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198007/commits/24f3a12f3f04da847624154cd97450929e4abe11
X-GitHub-Login: ryoku-cha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 01e80d1f3e6a..43bb53abff7e 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1447,8 +1447,8 @@ let
         mktplcRef = {
           name = "nix-ide";
           publisher = "jnoortheen";
-          version = "0.1.23";
-          sha256 = "sha256-64gwwajfgniVzJqgVLK9b8PfkNG5mk1W+qewKL7Dv0Q=";
+          version = "0.2.1";
+          sha256 = "sha256-yC4ybThMFA2ncGhp8BYD7IrwYiDU3226hewsRvJYKy4=";
         };
         meta = with lib; {
           changelog = "https://marketplace.visualstudio.com/items/jnoortheen.nix-ide/changelog";
