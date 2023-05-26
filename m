From: "Alexandre Pereira" <programming.hubmaking@slmail.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.elixir-lsp.vscode-elixir-ls: 0.13.0 -> 0.14.5
Date: Fri, 26 May 2023 09:26:23 +0000
Message-ID: <234181.patch.78a71d663be2@nixpkgs.nixlore.dev>
In-Reply-To: <234181@nixpkgs.nixlore.dev>
References: <234181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234181/commits/78a71d663be2b5dd22a254952ec6c91ed2c5add1
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 1597d6463e00f76f6327ae0354b5079f2a4cd3fe)
---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 9ccf44befa96..34aa73d08d2c 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1069,8 +1069,8 @@ let
         mktplcRef = {
           name = "elixir-ls";
           publisher = "JakeBecker";
-          version = "0.13.0";
-          sha256 = "sha256-1uaLFTMvkcYrYAt9qDdISJneKxHo9qsris70iowGW2s=";
+          version = "0.14.5";
+          sha256 = "sha256-5TQ7BSpN/hZukKN2xGP4UmLi3uqitUwXyZQAtguH/z8=";
         };
         meta = {
           changelog = "https://marketplace.visualstudio.com/items/JakeBecker.elixir-ls/changelog";
