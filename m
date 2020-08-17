From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.idris2-vim: init at 2020-05-25
Date: Mon, 17 Aug 2020 19:05:32 +0000
Message-ID: <93021.c675058524@nixpkgs.nixlore.dev>
In-Reply-To: <93021@nixpkgs.nixlore.dev>
References: <93021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93021#issuecomment-675058524
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind running it one more time, one of the packages is failing, but is fixed on master 3 hours ago https://github.com/nvim-treesitter/nvim-treesitter/commit/0b3cd6c131a5ee9e3377c6b348c2b8995a848967

```
https://github.com/NixOS/nixpkgs/pull/93021
1 package failed to build:
vimPlugins.nvim-treesitter

11 packages built:
vimPlugins.ale vimPlugins.defx-nvim vimPlugins.idris2-vim vimPlugins.lightline-bufferline vimPlugins.lightline-vim vimPlugins.neoformat vimPlugins.neosnippet-snippets vimPlugins.nvim-gdb vimPlugins.tagbar vimPlugins.vim-css-color vimPlugins.vim-graphql
```
