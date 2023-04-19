From: =?utf-8?q?Laure=CE=B7t?= <laurent@fainsin.bzh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] vscode-extensions.catppuccin.catppuccin-vsc-icons: 0.11.0 -> 0.12.0
Date: Wed, 19 Apr 2023 20:18:20 +0000
Message-ID: <227129.patch.eef455c7f170@nixpkgs.nixlore.dev>
In-Reply-To: <227129@nixpkgs.nixlore.dev>
References: <227129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227129/commits/eef455c7f17060dec75e17bd5b69a0f40d24d0b0
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 30cd54530d92..eb5052d20bd4 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -602,8 +602,8 @@ let
           mktplcRef = {
             name = "catppuccin-vsc-icons";
             publisher = "catppuccin";
-            version = "0.11.0";
-            sha256 = "sha256-wu2E6ip6Ux314X8nsrPfnqscBYWWnmmP6XJVsEkry30=";
+            version = "0.12.0";
+            sha256 = "sha256-i47tY6DSVtV8Yf6AgZ6njqfhaUFGEpgbRcBF70l2Xe0=";
           };
           meta = {
             description = "Soothing pastel icon theme for VSCode";
