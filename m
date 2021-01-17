From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim: add indent-blankline-nvim
Date: Sun, 17 Jan 2021 16:29:53 +0000
Message-ID: <109641.c761839570@nixpkgs.nixlore.dev>
In-Reply-To: <109641@nixpkgs.nixlore.dev>
References: <109641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109641#issuecomment-761839570
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109641` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- vimPlugins.vim-clap: log was empty

51 packages built:

- spacevim
- vimPlugins.Coqtail
- vimPlugins.SyntaxRange (vimPlugins.vim-SyntaxRange)
- vimPlugins.Tagbar (vimPlugins.tagbar)
- vimPlugins.airline (vimPlugins.vim-airline)
- vimPlugins.ale
- vimPlugins.aniseed
- vimPlugins.barbar-nvim
- vimPlugins.coc-denite
- vimPlugins.coc-explorer
- vimPlugins.coc-lua
- vimPlugins.coc-nvim
- vimPlugins.completion-nvim
- vimPlugins.conjure
- vimPlugins.denite (vimPlugins.denite-nvim)
- vimPlugins.deol-nvim
- vimPlugins.deoplete-fish
- vimPlugins.deoplete-khard
- vimPlugins.deoplete-nvim
- vimPlugins.deoplete-tabnine
- vimPlugins.fennel-vim
- vimPlugins.fern-vim
- vimPlugins.fzf-vim
- vimPlugins.indent-blankline-nvim
- vimPlugins.lh-brackets
- vimPlugins.lightline-ale
- vimPlugins.lualine-nvim
- vimPlugins.neoformat
- vimPlugins.neosnippet-snippets
- vimPlugins.nvim-dap
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-ts-rainbow
- vimPlugins.onehalf
- vimPlugins.polyglot (vimPlugins.vim-polyglot)
- vimPlugins.telescope-nvim
- vimPlugins.traces-vim
- vimPlugins.verilog_systemverilog-vim
- vimPlugins.vim-floaterm
- vimPlugins.vim-illuminate
- vimPlugins.vim-lsc
- vimPlugins.vim-lsp
- vimPlugins.vim-oscyank
- vimPlugins.vim-puppet
- vimPlugins.vim-rsi
- vimPlugins.vim-snippets
- vimPlugins.vim-vsnip
- vimPlugins.vim-yaml
- vimPlugins.vimtex
- vimPlugins.vista-vim
