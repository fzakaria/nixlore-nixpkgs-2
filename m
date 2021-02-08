From: "onsails" <onsails@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vim: add lspkind-nvim, auto-session, compe-tabnine; fix minimap-vim duplicate tag
Date: Mon, 08 Feb 2021 16:59:05 +0000
Message-ID: <111954.c775290521@nixpkgs.nixlore.dev>
In-Reply-To: <111954@nixpkgs.nixlore.dev>
References: <111954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111954#issuecomment-775290521
X-GitHub-Login: onsails
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> not related to your changes, but
> 
> ```
> https://github.com/NixOS/nixpkgs/pull/111954
> 
> 1 package failed to build:
> vimPlugins.minimap-vim
> 
> 48 packages built:
> spacevim vimPlugins.YouCompleteMe vimPlugins.ale vimPlugins.aniseed vimPlugins.auto-session vimPlugins.chadtree vimPlugins.coc-explorer vimPlugins.compe-tabnine vimPlugins.conjure vimPlugins.defx-nvim vimPlugins.denite vimPlugins.deoplete-fish vimPlugins.deoplete-khard vimPlugins.deoplete-lsp vimPlugins.deoplete-nvim vimPlugins.deoplete-vim-lsp vimPlugins.fern-vim vimPlugins.galaxyline-nvim vimPlugins.gentoo-syntax vimPlugins.ghcid vimPlugins.gitgutter vimPlugins.gitsigns-nvim vimPlugins.lsp-status-nvim vimPlugins.lspkind-nvim vimPlugins.lspsaga-nvim vimPlugins.lualine-nvim vimPlugins.neoformat vimPlugins.nvim-compe vimPlugins.nvim-dap vimPlugins.nvim-lightbulb vimPlugins.nvim-lspconfig vimPlugins.nvim-lsputils vimPlugins.nvim-treesitter vimPlugins.nvim-ts-rainbow vimPlugins.oceanic-next vimPlugins.popfix vimPlugins.telescope-nvim vimPlugins.unite vimPlugins.vim-clap vimPlugins.vim-floaterm vimPlugins.vim-pencil vimPlugins.vim-plug vimPlugins.vim-smoothie vimPlugins.vim-snippets vimPlugins.vimspector vimPlugins.vimtex vimPlugins.vista-vim vimPlugins.zephyr-nvim
> ```

I've just commited fix to upstream and its patch here
