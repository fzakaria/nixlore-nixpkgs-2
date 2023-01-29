From: "datafoo" <34766150+datafoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.streetsidesoftware.code-spell-checker: 2.14.0 -> 2.15.0
Date: Sun, 29 Jan 2023 12:24:46 +0000
Message-ID: <213355.patch.2f0c31d5791f@nixpkgs.nixlore.dev>
In-Reply-To: <213355@nixpkgs.nixlore.dev>
References: <213355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213355/commits/2f0c31d5791f8d14b280bb86277ecdd38918ba0f
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cfb307f15fa373eb99cc49a37d2753f0dabd3015)
---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f5e8602f35c9..0d1065cf62fe 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -2522,8 +2522,8 @@ let
         mktplcRef = {
           name = "code-spell-checker";
           publisher = "streetsidesoftware";
-          version = "2.14.0";
-          sha256 = "sha256-DvcQ0wNmWqmMen7jYVP0tCDz/wdzBb56An+OaD3d4xA=";
+          version = "2.15.0";
+          sha256 = "sha256-YfcO/01nO+92xZEJgYyLYAkqXMqfV/QDkcN9Dnjp5ZA=";
         };
         meta = with lib; {
           changelog = "https://marketplace.visualstudio.com/items/streetsidesoftware.code-spell-checker/changelog";
