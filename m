From: "Alexandre Pereira" <programming.hubmaking@slmail.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vscode-extensions.elixir-lsp.vscode-elixir-ls: 0.13.0 -> 0.14.5
Date: Wed, 03 May 2023 20:45:35 +0000
Message-ID: <229744.patch.1597d6463e00@nixpkgs.nixlore.dev>
In-Reply-To: <229744@nixpkgs.nixlore.dev>
References: <229744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229744/commits/1597d6463e00f76f6327ae0354b5079f2a4cd3fe
X-GitHub-Login: alexjp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/vscode/extensions/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/vscode/extensions/default.nix b/pkgs/applications/editors/vscode/extensions/default.nix
index 394c89c83191..4772f81b9bc7 100644
--- a/pkgs/applications/editors/vscode/extensions/default.nix
+++ b/pkgs/applications/editors/vscode/extensions/default.nix
@@ -1053,8 +1053,8 @@ let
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
