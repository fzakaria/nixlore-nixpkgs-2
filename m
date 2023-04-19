From: =?utf-8?q?Laure=CE=B7t?= <laurent@fainsin.bzh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vscode-extensions.catppuccin.catppuccin-vsc-icons: 0.10.0 -> 0.11.0
Date: Wed, 19 Apr 2023 20:18:19 +0000
Message-ID: <227129.patch.046dff39fcdb@nixpkgs.nixlore.dev>
In-Reply-To: <227129@nixpkgs.nixlore.dev>
References: <227129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227129/commits/046dff39fcdb5005154433a19b2b94b84651d850
X-GitHub-Login: Laurent2916
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index f039abda5f6a..30cd54530d92 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -602,8 +602,8 @@ let
           mktplcRef = {
             name = "catppuccin-vsc-icons";
             publisher = "catppuccin";
-            version = "0.10.0";
-            sha256 = "sha256-ikDF2BL4/+JVo74iOrokJ188kYHxLKzqeAM6J75FjOE=";
+            version = "0.11.0";
+            sha256 = "sha256-wu2E6ip6Ux314X8nsrPfnqscBYWWnmmP6XJVsEkry30=";
           };
           meta = {
             description = "Soothing pastel icon theme for VSCode";
