From: "Andrey Kuznetsov" <fear@loathing.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] vimPlugins.galaxyline-nvim: fix branch
Date: Tue, 19 Jan 2021 17:17:25 +0000
Message-ID: <109984.patch.5bb4f7ec81ab@nixpkgs.nixlore.dev>
In-Reply-To: <109984@nixpkgs.nixlore.dev>
References: <109984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109984/commits/5bb4f7ec81ab1692cce12e0c92330d5f65b99e40
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/vim-plugin-names | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index d35f647126c8..ba3344f9b6e9 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -132,7 +132,7 @@ gentoo/gentoo-syntax
 GEverding/vim-hocon
 gfanto/fzf-lsp.nvim@main
 gibiansky/vim-textobj-haskell
-glepnir/galaxyline.nvim
+glepnir/galaxyline.nvim@main
 glts/vim-textobj-comment
 godlygeek/csapprox
 godlygeek/tabular
