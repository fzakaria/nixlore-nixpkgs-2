From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vim: add nvim-peekup
Date: Thu, 11 Feb 2021 12:42:53 +0000
Message-ID: <112765.c777427617@nixpkgs.nixlore.dev>
In-Reply-To: <112765@nixpkgs.nixlore.dev>
References: <112765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112765#issuecomment-777427617
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112765` at 7fa0ee80 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages built:

- spacevim <https://gist.github.com/1a32b138bb443c8eb1acc092f648bdf0>
- vimPlugins.denite-nvim <https://gist.github.com/266bd95b755337fd10734fd4ddf50323>
- vimPlugins.git-messenger-vim <https://gist.github.com/06a3884e23ac9164d58d79d13bbcc94c>
- vimPlugins.lspsaga-nvim <https://gist.github.com/5f399b8e37ffa777592fa949f7e6dee1>
- vimPlugins.minimap-vim <https://gist.github.com/1d0071dad41d19aa9f31bee0ec4d16f1>
- vimPlugins.nerdtree <https://gist.github.com/b2bce87e1348b1d0f4db075c71d19d93>
- vimPlugins.nvim-compe <https://gist.github.com/d354fc42e8a22556b2f9f8794afcf22c>
- vimPlugins.nvim-peekup <https://gist.github.com/5d6cb276a0c23d544971ddde2a5a0518>
- vimPlugins.nvim-treesitter <https://gist.github.com/90edd22e1a523268a79e7cb647877b23>
- vimPlugins.vim-gitgutter <https://gist.github.com/43cdc4bb251bec716062dc2bb1014eda>

  18 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:1581:5:
```
     |
1581 |     meta.homepage = "https://github.com/rhysd/git-messenger.vim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2278:5:
```
     |
2278 |     meta.homepage = "https://github.com/glepnir/lspsaga.nvim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2362:5:
```
     |
2362 |     meta.homepage = "https://github.com/wfxr/minimap.vim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2818:5:
```
     |
2818 |     meta.homepage = "https://github.com/preservim/nerdtree/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2926:5:
```
     |
2926 |     meta.homepage = "https://github.com/hrsh7th/nvim-compe/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3070:5:
```
     |
3070 |     meta.homepage = "https://github.com/gennaro-tedesco/nvim-peekup/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3118:5:
```
     |
3118 |     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:5666:5:
```
     |
5666 |     meta.homepage = "https://github.com/airblade/vim-gitgutter/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:928:5:
```
    |
928 |     meta.homepage = "https://github.com/Shougo/denite.nvim/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:1581:5:
```
     |
1581 |     meta.homepage = "https://github.com/rhysd/git-messenger.vim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2278:5:
```
     |
2278 |     meta.homepage = "https://github.com/glepnir/lspsaga.nvim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2362:5:
```
     |
2362 |     meta.homepage = "https://github.com/wfxr/minimap.vim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2818:5:
```
     |
2818 |     meta.homepage = "https://github.com/preservim/nerdtree/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2926:5:
```
     |
2926 |     meta.homepage = "https://github.com/hrsh7th/nvim-compe/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3070:5:
```
     |
3070 |     meta.homepage = "https://github.com/gennaro-tedesco/nvim-peekup/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3118:5:
```
     |
3118 |     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:5666:5:
```
     |
5666 |     meta.homepage = "https://github.com/airblade/vim-gitgutter/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:928:5:
```
    |
928 |     meta.homepage = "https://github.com/Shougo/denite.nvim/";
    |     ^
```
