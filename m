From: =?utf-8?q?Laure=CE=B7t?= <laurent@fainsin.bzh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] vscode-extensions.catppuccin.catppuccin-vsc-icons: 0.9.0 -> 0.10.0
Date: Wed, 19 Apr 2023 20:18:18 +0000
Message-ID: <227129.patch.8cfe7c9b1b91@nixpkgs.nixlore.dev>
In-Reply-To: <227129@nixpkgs.nixlore.dev>
References: <227129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227129/commits/8cfe7c9b1b91f82a8bf76f241a2bb8092ba8c057
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index adb9c9d479ee..f039abda5f6a 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -602,8 +602,8 @@ let
           mktplcRef = {
             name = "catppuccin-vsc-icons";
             publisher = "catppuccin";
-            version = "0.9.0";
-            sha256 = "sha256-CTR4lNm8MRjFCaBM8Euk2LAhszwV8n9rsNHGWL+cp84=";
+            version = "0.10.0";
+            sha256 = "sha256-ikDF2BL4/+JVo74iOrokJ188kYHxLKzqeAM6J75FjOE=";
           };
           meta = {
             description = "Soothing pastel icon theme for VSCode";
