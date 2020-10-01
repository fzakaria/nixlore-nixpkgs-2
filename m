From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add TabNine cli and completion-tabnine vim plugin
Date: Thu, 01 Oct 2020 17:20:49 +0000
Message-ID: <99264.r500562298@nixpkgs.nixlore.dev>
In-Reply-To: <99264@nixpkgs.nixlore.dev>
References: <99264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99264#pullrequestreview-500562298
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind updating `vim-clap`'s cargoSha, looks like they updated the lockfile

```
https://github.com/NixOS/nixpkgs/pull/99264
2 packages marked as broken and skipped:
tabnine vimPlugins.completion-tabnine

1 package failed to build:
vimPlugins.vim-clap

41 packages built:
vimPlugins.Coqtail vimPlugins.Supertab vimPlugins.Syntastic vimPlugins.Tagbar vimPlugins.YouCompleteMe vimPlugins.ale vimPlugins.coc-explorer vimPlugins.coc-markdownlint vimPlugins.completion-nvim vimPlugins.diagnostic-nvim vimPlugins.direnv-vim vimPlugins.easymotion vimPlugins.fugitive vimPlugins.lh-brackets vimPlugins.lh-vim-lib vimPlugins.neoformat vimPlugins.neoterm vimPlugins.nvim-gdb vimPlugins.nvim-treesitter vimPlugins.polyglot vimPlugins.tmuxNavigator vimPlugins.vim-abolish vimPlugins.vim-autoformat vimPlugins.vim-cue vimPlugins.vim-elixir vimPlugins.vim-go vimPlugins.vim-gutentags vimPlugins.vim-javascript-syntax vimPlugins.vim-jsx-pretty vimPlugins.vim-lsc vimPlugins.vim-lsp vimPlugins.vim-monokai vimPlugins.vim-rails vimPlugins.vim-snippets vimPlugins.vim-test vimPlugins.vim-visual-multi vimPlugins.vim-which-key vimPlugins.vimspector vimPlugins.vimtex vimPlugins.vista-vim vimPlugins.yats-vim
```
