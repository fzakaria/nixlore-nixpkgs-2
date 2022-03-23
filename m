From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update
Date: Wed, 23 Mar 2022 03:30:14 +0000
Message-ID: <165240.c1075877858@nixpkgs.nixlore.dev>
In-Reply-To: <165240@nixpkgs.nixlore.dev>
References: <165240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165240#issuecomment-1075877858
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 165240` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- vimPlugins.mkdx: plain log <https://termbin.com/5p3wu>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/201d26fa6e96db62eb080f3c4639bfab/raw/index.html>

  1 package failed to build and are new build failure:

- vimPlugins.hop-nvim: plain log <https://termbin.com/bo6e>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/819631b8bd35ae8972029b58c571d494/raw/index.html>

147 packages built:

- spacevim
- tests.vim.test_vim_with_vim_nix
- vimPlugins.Coqtail
- vimPlugins.FTerm-nvim
- vimPlugins.LeaderF
- vimPlugins.SchemaStore-nvim
- vimPlugins.SpaceVim
- vimPlugins.YouCompleteMe
- vimPlugins.aerial-nvim
- vimPlugins.ale
- vimPlugins.aniseed
- vimPlugins.auto-session
- vimPlugins.better-escape-nvim
- vimPlugins.bufexplorer
- vimPlugins.bufferline-nvim
- vimPlugins.calendar-vim
- vimPlugins.catppuccin-nvim
- vimPlugins.chadtree
- vimPlugins.ci_dark
- vimPlugins.cmp-nvim-lsp-document-symbol
- vimPlugins.cmp-nvim-ultisnips
- vimPlugins.coc-nvim
- vimPlugins.codi-vim
- vimPlugins.comment-nvim
- vimPlugins.completion-treesitter
- vimPlugins.coq_nvim
- vimPlugins.crates-nvim
- vimPlugins.ctrlp-vim
- vimPlugins.deol-nvim
- vimPlugins.deoplete-lsp
- vimPlugins.dracula-vim
- vimPlugins.dressing-nvim
- vimPlugins.edge
- vimPlugins.everforest
- vimPlugins.feline-nvim
- vimPlugins.fern-vim
- vimPlugins.fidget-nvim
- vimPlugins.formatter-nvim
- vimPlugins.ghcid
- vimPlugins.gitsigns-nvim
- vimPlugins.glow-nvim
- vimPlugins.gruvbox-material
- vimPlugins.gruvbox-nvim
- vimPlugins.hologram-nvim
- vimPlugins.jellybeans-nvim
- vimPlugins.kanagawa-nvim
- vimPlugins.lean-nvim
- vimPlugins.lexima-vim
- vimPlugins.lightline-vim
- vimPlugins.lir-nvim
- vimPlugins.litee-calltree-nvim
- vimPlugins.litee-symboltree-nvim
- vimPlugins.lspsaga-nvim
- vimPlugins.lualine-nvim
- vimPlugins.luasnip
- vimPlugins.lush-nvim
- vimPlugins.mini-nvim
- vimPlugins.mkdir-nvim
- vimPlugins.mru
- vimPlugins.ncm2
- vimPlugins.ncm2-jedi
- vimPlugins.neogit
- vimPlugins.neomake
- vimPlugins.neorg
- vimPlugins.nightfox-nvim
- vimPlugins.nordic-nvim
- vimPlugins.null-ls-nvim
- vimPlugins.numb-nvim
- vimPlugins.nvim-autopairs
- vimPlugins.nvim-base16
- vimPlugins.nvim-bqf
- vimPlugins.nvim-cmp
- vimPlugins.nvim-code-action-menu
- vimPlugins.nvim-comment
- vimPlugins.nvim-dap
- vimPlugins.nvim-dap-ui
- vimPlugins.nvim-gps
- vimPlugins.nvim-hlslens
- vimPlugins.nvim-lsp-ts-utils
- vimPlugins.nvim-lspconfig
- vimPlugins.nvim-metals
- vimPlugins.nvim-notify
- vimPlugins.nvim-scrollview
- vimPlugins.nvim-spectre
- vimPlugins.nvim-tree-lua
- vimPlugins.nvim-treesitter
- vimPlugins.nvim-treesitter-pyfold
- vimPlugins.nvim-ts-context-commentstring
- vimPlugins.nvim-ts-rainbow
- vimPlugins.nvimdev-nvim
- vimPlugins.onedark-nvim
- vimPlugins.onedarkpro-nvim
- vimPlugins.orgmode
- vimPlugins.papercolor-theme
- vimPlugins.plenary-nvim
- vimPlugins.refactoring-nvim
- vimPlugins.rest-nvim
- vimPlugins.rnvimr
- vimPlugins.rust-tools-nvim
- vimPlugins.sonokai
- vimPlugins.splitjoin-vim
- vimPlugins.stabilize-nvim
- vimPlugins.syntastic
- vimPlugins.tagbar
- vimPlugins.telescope-cheat-nvim
- vimPlugins.telescope-frecency-nvim
- vimPlugins.telescope-fzf-native-nvim
- vimPlugins.telescope-fzf-writer-nvim
- vimPlugins.telescope-fzy-native-nvim
- vimPlugins.telescope-nvim
- vimPlugins.telescope-symbols-nvim
- vimPlugins.telescope-z-nvim
- vimPlugins.telescope-zoxide
- vimPlugins.thumbnail-vim
- vimPlugins.trouble-nvim
- vimPlugins.vim-DetectSpellLang
- vimPlugins.vim-addon-xdebug
- vimPlugins.vim-bracketed-paste
- vimPlugins.vim-clap
- vimPlugins.vim-colorschemes
- vimPlugins.vim-dirvish
- vimPlugins.vim-endwise
- vimPlugins.vim-fireplace
- vimPlugins.vim-gist
- vimPlugins.vim-go
- vimPlugins.vim-gruvbox8
- vimPlugins.vim-hardtime
- vimPlugins.vim-illuminate
- vimPlugins.vim-javacomplete2
- vimPlugins.vim-move
- vimPlugins.vim-projectionist
- vimPlugins.vim-ragtag
- vimPlugins.vim-ruby
- vimPlugins.vim-sandwich
- vimPlugins.vim-scriptease
- vimPlugins.vim-sleuth
- vimPlugins.vim-snippets
- vimPlugins.vim-startuptime
- vimPlugins.vim-tpipeline
- vimPlugins.vim-ultest
- vimPlugins.vim-visual-multi
- vimPlugins.vimspector
- vimPlugins.vimtex
- vimPlugins.webapi-vim
- vimPlugins.which-key-nvim
- vimPlugins.wilder-nvim
- vimPlugins.zig-vim
