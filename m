From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins: update
Date: Wed, 30 Jun 2021 06:01:42 +0000
Message-ID: <128723.r695723659@nixpkgs.nixlore.dev>
In-Reply-To: <128723@nixpkgs.nixlore.dev>
References: <128723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128723#pullrequestreview-695723659
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

hop-nvim messed up their docs. I'll open a PR

```
https://github.com/NixOS/nixpkgs/pull/128723

1 package failed to build:
vimPlugins.hop-nvim

50 packages built:
spacevim vimPlugins.ale vimPlugins.chadtree vimPlugins.coc-nvim vimPlugins.completion-treesitter vimPlugins.csv vimPlugins.denite vimPlugins.deoplete-fish vimPlugins.deoplete-khard vimPlugins.deoplete-nvim vimPlugins.diffview-nvim vimPlugins.friendly-snippets vimPlugins.gruvbox-nvim vimPlugins.julia-vim vimPlugins.lightspeed-nvim vimPlugins.lsp_signature-nvim vimPlugins.luasnip vimPlugins.lush-nvim vimPlugins.minimap-vim vimPlugins.neoformat vimPlugins.neogit vimPlugins.neorg vimPlugins.nvim-autopairs vimPlugins.nvim-bufferline-lua vimPlugins.nvim-compe vimPlugins.nvim-dap-ui vimPlugins.nvim-highlite vimPlugins.nvim-jdtls vimPlugins.nvim-lspconfig vimPlugins.nvim-tree-lua vimPlugins.nvim-treesitter vimPlugins.nvim-treesitter-textobjects vimPlugins.packer-nvim vimPlugins.polyglot vimPlugins.quickrun vimPlugins.snap vimPlugins.splitjoin-vim vimPlugins.telescope-frecency-nvim vimPlugins.telescope-fzf-writer-nvim vimPlugins.telescope-fzy-native-nvim vimPlugins.telescope-nvim vimPlugins.telescope-symbols-nvim vimPlugins.telescope-z-nvim vimPlugins.todo-comments-nvim vimPlugins.vim-go vimPlugins.vim-orgmode vimPlugins.vim-snippets vimPlugins.vim-startuptime vimPlugins.vim-ultest vimPlugins.vimtex
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
