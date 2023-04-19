From: =?utf-8?q?Laure=CE=B7t?= <laurent@fainsin.bzh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] vscode-extensions.catppuccin.catppuccin-vsc-icons: 0.8.0 -> 0.9.0
Date: Wed, 19 Apr 2023 20:18:17 +0000
Message-ID: <227129.patch.42146b38b42d@nixpkgs.nixlore.dev>
In-Reply-To: <227129@nixpkgs.nixlore.dev>
References: <227129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227129/commits/42146b38b42d01c2469c7713ecf6ce4050522549
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index eb79502b920c..adb9c9d479ee 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -602,8 +602,8 @@ let
           mktplcRef = {
             name = "catppuccin-vsc-icons";
             publisher = "catppuccin";
-            version = "0.8.0";
-            sha256 = "sha256-yAiFlQZxVsYq7/TnLkvaknLA/szq8z1+zH8pCg9cs2w=";
+            version = "0.9.0";
+            sha256 = "sha256-CTR4lNm8MRjFCaBM8Euk2LAhszwV8n9rsNHGWL+cp84=";
           };
           meta = {
             description = "Soothing pastel icon theme for VSCode";
