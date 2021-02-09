From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim: add lspkind-nvim, auto-session, compe-tabnine; fix minimap-vim duplicate tag
Date: Tue, 09 Feb 2021 16:02:35 +0000
Message-ID: <111954.r586713341@nixpkgs.nixlore.dev>
In-Reply-To: <111954@nixpkgs.nixlore.dev>
References: <111954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111954#pullrequestreview-586713341
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 111954 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  1 package failed to build:

- vimPlugins.minimap-vim    48 packages built:

- spacevim
- vimPlugins.YouCompleteMe
- vimPlugins.ale
- vimPlugins.aniseed
- vimPlugins.auto-session
- vimPlugins.chadtree
- vimPlugins.coc-explorer
- vimPlugins.compe-tabnine
- vimPlugins.conjure
- vimPlugins.defx-nvim
- vimPlugins.denite (vimPlugins.denite-nvim)
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-lsp
- vimPlugins.deoplete-nvim
- vimPlugins.deoplete-vim-lsp
- vimPlugins.fern-vim
- vimPlugins.galaxyline-nvim
- vimPlugins.gentoo-syntax
- vimPlugins.ghcid
- vimPlugins.gitgutter (vimPlugins.vim-gitgutter)
- vimPlugins.gitsigns-nvim
- vimPlugins.lsp-status-nvim
- vimPlugins.lspkind-nvim
- vimPlugins.lspsaga-nvim
- vimPlugins.lualine-nvim
- vimPlugins.neoformat
- vimPlugins.nvim-compe
- vimPlugins.nvim-dap
- vimPlugins.nvim-lightbulb
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-lsputils
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-ts-rainbow
- vimPlugins.oceanic-next
- vimPlugins.popfix
- vimPlugins.telescope-nvim
- vimPlugins.unite (vimPlugins.unite-vim)
- vimPlugins.vim-clap
- vimPlugins.vim-floaterm
- vimPlugins.vim-pencil
- vimPlugins.vim-plug
- vimPlugins.vim-smoothie
- vimPlugins.vim-snippets
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.vista-vim
- vimPlugins.zephyr-nvim

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
