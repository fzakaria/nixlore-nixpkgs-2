From: "Valentin" <Vinetos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] vimPlugins.sonokai: remove duplicate
Date: Thu, 18 Feb 2021 19:37:07 +0000
Message-ID: <113640.patch.a03a80c43456@nixpkgs.nixlore.dev>
In-Reply-To: <113640@nixpkgs.nixlore.dev>
References: <113640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113640/commits/a03a80c43456f8c3eb02e7b0053eb075c84438ba
X-GitHub-Login: Vinetos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/vim-plugins/vim-plugin-names | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/misc/vim-plugins/vim-plugin-names b/pkgs/misc/vim-plugins/vim-plugin-names
index 3792c27ee148..c52fc140c97a 100644
--- a/pkgs/misc/vim-plugins/vim-plugin-names
+++ b/pkgs/misc/vim-plugins/vim-plugin-names
@@ -506,7 +506,6 @@ rust-lang/rust.vim
 ryanoasis/vim-devicons
 ryvnf/readline.vim
 sainnhe/sonokai
-sainnhe/sonokai
 sakhnik/nvim-gdb
 saltstack/salt-vim
 samoshkin/vim-mergetool
