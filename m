From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Adding various vim plugins
Date: Thu, 18 Feb 2021 08:44:16 +0000
Message-ID: <113563.c781181331@nixpkgs.nixlore.dev>
In-Reply-To: <113563@nixpkgs.nixlore.dev>
References: <113563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113563#issuecomment-781181331
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113563` at 168ed7bd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/ea4ce5635f26794010b292fcb17a6121>

  1 package built:

- spacevim <https://gist.github.com/8c88004ba1d3691d642d061ea96b27ea>

--------

Result of `nixpkgs-review pr 113563` at 168ed7bd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/04037f725d0bfb459e9a2da538f41d97>

  53 packages built:

- spacevim <https://gist.github.com/1b832ef3386016029eb443f00f589587>
- vimPlugins.Coqtail <https://gist.github.com/0673d4302eebf9ebd49c3237693a0ef4>
- vimPlugins.ale <https://gist.github.com/23f40a9e1d35d73aba80e71e8128f672>
- vimPlugins.barbar-nvim <https://gist.github.com/033fbf91e7ce05a4eae96efc3f2f07fe>
- vimPlugins.chadtree <https://gist.github.com/0248944cd1a6060b3452e9ed7056cbce>
- vimPlugins.coc-fzf <https://gist.github.com/d0dda96309aa2efde10adb2135c2dd90>
- vimPlugins.compe-tabnine <https://gist.github.com/84f09382a2823382c1e7217201bdaa99>
- vimPlugins.denite-nvim <https://gist.github.com/f13bffeb429eddd6b5d8c1543164d4c8>
- vimPlugins.galaxyline-nvim <https://gist.github.com/508686573b9941db34fea78f59079f74>
- vimPlugins.git-messenger-vim <https://gist.github.com/7f6af90026a1a953ba1c96159864feb9>
- vimPlugins.gitsigns-nvim <https://gist.github.com/bf081b4d0d9b22c108847aff09e2ba4f>
- vimPlugins.kotlin-vim <https://gist.github.com/33581d533249a1cda0d81bbf9e4d8c00>
- vimPlugins.lf-vim <https://gist.github.com/4a4bf5a29f670f081d4633d2e053369d>
- vimPlugins.lsp-status-nvim <https://gist.github.com/47cbf12be92240c588dbcdc4a4526390>
- vimPlugins.lsp_extensions-nvim <https://gist.github.com/2b92f55ac013827e28a8121c8b3d37d9>
- vimPlugins.lspsaga-nvim <https://gist.github.com/46aca77ede2ddc6cffb0b7102460203b>
- vimPlugins.lualine-nvim <https://gist.github.com/a1b99baf1346d6b01c816fd094d7e070>
- vimPlugins.nerdcommenter <https://gist.github.com/451e0534497f33bc84056b09c5d02751>
- vimPlugins.nvim-compe <https://gist.github.com/58edd1f6ea8534c6265637446a2d4498>
- vimPlugins.nvim-gdb <https://gist.github.com/aef7e5aa925faf81dfda43c28a6861a1>
- vimPlugins.nvim-hlslens <https://gist.github.com/ea464b96f12c966b8e366f318b929f11>
- vimPlugins.nvim-lightbulb <https://gist.github.com/2e2f95612c18453ab152533f862a7a2a>
- vimPlugins.nvim-lspconfig <https://gist.github.com/5a02d9ef25f2eb69e794b2ad00e3e424>
- vimPlugins.nvim-peekup <https://gist.github.com/bcef7c99f20556033d70c6a19e65ee47>
- vimPlugins.nvim-tree-lua <https://gist.github.com/39c83c1d6686d86fe59c913a947bc4dc>
- vimPlugins.nvim-treesitter <https://gist.github.com/d9c7343e072a6e4d5b663682a6b42628>
- vimPlugins.nvim-treesitter-context <https://gist.github.com/68ad09300da035499448c6eab72f9c20>
- vimPlugins.nvim-treesitter-textobjects <https://gist.github.com/2f03d01ac2b4ac548914b21a5d1e0715>
- vimPlugins.nvim-web-devicons <https://gist.github.com/af59ad821ff8a09ca8c07e9570c727d5>
- vimPlugins.one-nvim <https://gist.github.com/794ef54cefc6bbea6ea59aea87b346fd>
- vimPlugins.packer-nvim <https://gist.github.com/ec560f4d6fa5f7887a0f4dc3cfbaf08e>
- vimPlugins.playground <https://gist.github.com/d7ab64c4934b26699cf91f0fc542da62>
- vimPlugins.rust-vim <https://gist.github.com/88819dae7d31c6d74225d91b77381cc0>
- vimPlugins.tagbar <https://gist.github.com/637ca63418cfce42a822b53609da9c24>
- vimPlugins.vifm-vim <https://gist.github.com/012bc82b752e06b859c2fffc6ba92be9>
- vimPlugins.vim-airline <https://gist.github.com/a8bf05165573c43244139895faa4efcf>
- vimPlugins.vim-android <https://gist.github.com/527921d0e921fdec757a076d83d2dd65>
- vimPlugins.vim-floaterm <https://gist.github.com/bfbe5fe8bcec929e5f2df953e9936162>
- vimPlugins.vim-fugitive <https://gist.github.com/6d53f86819bde74f6f1b2f1bd5015a8e>
- vimPlugins.vim-gitgutter <https://gist.github.com/0f3612154479a7e9b37f7db946cd3f87>
- vimPlugins.vim-go <https://gist.github.com/a8b187e507a06a9008c11635439f4226>
- vimPlugins.vim-hcl <https://gist.github.com/bebcc73d7bf3dcee89dad1fea533eb46>
- vimPlugins.vim-pandoc-syntax <https://gist.github.com/18daf82efe951a2c8a5df01c1ec84ed2>
- vimPlugins.vim-racer <https://gist.github.com/499f88452a20ba222618158765c7b71a>
- vimPlugins.vim-ragtag <https://gist.github.com/f7272a86f1a229c621ba11a4bce85980>
- vimPlugins.vim-smt2 <https://gist.github.com/a0acc3d1f5eb4f5309eef33596c91eb8>
- vimPlugins.vim-sourcetrail <https://gist.github.com/a7e38cc361bc57fbe8a2004d2dd3b447>
- vimPlugins.vim-test <https://gist.github.com/2c81b7f074aaa1b4ccd52e152ffba5b8>
- vimPlugins.vim-visual-multi <https://gist.github.com/5424449b2b4bbdac3455efd900c9c27e>
- vimPlugins.vimspector <https://gist.github.com/9db09854c2d335ddd9f8dcddc094c432>
- vimPlugins.vimux <https://gist.github.com/82ab89fa22a5a95b352d9df4204eeafc>
- vimPlugins.vista-vim <https://gist.github.com/83911df27a5a1c2f0156d538e7f5beda>
- vimPlugins.yats-vim <https://gist.github.com/8acd9818aa1a39a78c3870aadb146d6d>

  104 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:1521:5:
```
     |
1521 |     meta.homepage = "https://github.com/glepnir/galaxyline.nvim/";
     |     ^
```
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

Near pkgs/misc/vim-plugins/generated.nix:1605:5:
```
     |
1605 |     meta.homepage = "https://github.com/lewis6991/gitsigns.nvim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2026:5:
```
     |
2026 |     meta.homepage = "https://github.com/udalov/kotlin-vim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2146:5:
```
     |
2146 |     meta.homepage = "https://github.com/ptzz/lf.vim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2242:5:
```
     |
2242 |     meta.homepage = "https://github.com/nvim-lua/lsp-status.nvim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2254:5:
```
     |
2254 |     meta.homepage = "https://github.com/nvim-lua/lsp_extensions.nvim/";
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

Near pkgs/misc/vim-plugins/generated.nix:2290:5:
```
     |
2290 |     meta.homepage = "https://github.com/hoob3rt/lualine.nvim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:267:5:
```
    |
267 |     meta.homepage = "https://github.com/romgrk/barbar.nvim/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2806:5:
```
     |
2806 |     meta.homepage = "https://github.com/preservim/nerdcommenter/";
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

Near pkgs/misc/vim-plugins/generated.nix:2974:5:
```
     |
2974 |     meta.homepage = "https://github.com/sakhnik/nvim-gdb/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2998:5:
```
     |
2998 |     meta.homepage = "https://github.com/kevinhwang91/nvim-hlslens/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3034:5:
```
     |
3034 |     meta.homepage = "https://github.com/kosayoda/nvim-lightbulb/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3046:5:
```
     |
3046 |     meta.homepage = "https://github.com/neovim/nvim-lspconfig/";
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

Near pkgs/misc/vim-plugins/generated.nix:3106:5:
```
     |
3106 |     meta.homepage = "https://github.com/kyazdani42/nvim-tree.lua/";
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

Near pkgs/misc/vim-plugins/generated.nix:3130:5:
```
     |
3130 |     meta.homepage = "https://github.com/romgrk/nvim-treesitter-context/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3154:5:
```
     |
3154 |     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3178:5:
```
     |
3178 |     meta.homepage = "https://github.com/kyazdani42/nvim-web-devicons/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3238:5:
```
     |
3238 |     meta.homepage = "https://github.com/Th3Whit3Wolf/one-nvim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3298:5:
```
     |
3298 |     meta.homepage = "https://github.com/wbthomason/packer.nvim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3382:5:
```
     |
3382 |     meta.homepage = "https://github.com/nvim-treesitter/playground/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3671:5:
```
     |
3671 |     meta.homepage = "https://github.com/rust-lang/rust.vim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:399:5:
```
    |
399 |     meta.homepage = "https://github.com/ms-jpq/chadtree/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:4056:5:
```
     |
4056 |     meta.homepage = "https://github.com/preservim/tagbar/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:4394:5:
```
     |
4394 |     meta.homepage = "https://github.com/vifm/vifm.vim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:4658:5:
```
     |
4658 |     meta.homepage = "https://github.com/vim-airline/vim-airline/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:4694:5:
```
     |
4694 |     meta.homepage = "https://github.com/hsanson/vim-android/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:507:5:
```
    |
507 |     meta.homepage = "https://github.com/antoinemadec/coc-fzf/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:5570:5:
```
     |
5570 |     meta.homepage = "https://github.com/voldikss/vim-floaterm/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:5618:5:
```
     |
5618 |     meta.homepage = "https://github.com/tpope/vim-fugitive/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:5690:5:
```
     |
5690 |     meta.homepage = "https://github.com/airblade/vim-gitgutter/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:5738:5:
```
     |
5738 |     meta.homepage = "https://github.com/fatih/vim-go/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:5846:5:
```
     |
5846 |     meta.homepage = "https://github.com/jvirtanen/vim-hcl/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:628:5:
```
    |
628 |     meta.homepage = "https://github.com/tzachar/compe-tabnine/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:6869:5:
```
     |
6869 |     meta.homepage = "https://github.com/vim-pandoc/vim-pandoc-syntax/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:7157:5:
```
     |
7157 |     meta.homepage = "https://github.com/racer-rust/vim-racer/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:7181:5:
```
     |
7181 |     meta.homepage = "https://github.com/tpope/vim-ragtag/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:736:5:
```
    |
736 |     meta.homepage = "https://github.com/whonore/Coqtail/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:7469:5:
```
     |
7469 |     meta.homepage = "https://github.com/bohlender/vim-smt2/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:7541:5:
```
     |
7541 |     meta.homepage = "https://github.com/CoatiSoftware/vim-sourcetrail/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:75:5:
```
   |
75 |     meta.homepage = "https://github.com/dense-analysis/ale/";
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:7722:5:
```
     |
7722 |     meta.homepage = "https://github.com/vim-test/vim-test/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:7986:5:
```
     |
7986 |     meta.homepage = "https://github.com/mg979/vim-visual-multi/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:8275:5:
```
     |
8275 |     meta.homepage = "https://github.com/puremourning/vimspector/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:8299:5:
```
     |
8299 |     meta.homepage = "https://github.com/preservim/vimux/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:8335:5:
```
     |
8335 |     meta.homepage = "https://github.com/liuchengxu/vista.vim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:8456:5:
```
     |
8456 |     meta.homepage = "https://github.com/HerringtonDarkholme/yats.vim/";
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

Near pkgs/misc/vim-plugins/generated.nix:1521:5:
```
     |
1521 |     meta.homepage = "https://github.com/glepnir/galaxyline.nvim/";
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

Near pkgs/misc/vim-plugins/generated.nix:1605:5:
```
     |
1605 |     meta.homepage = "https://github.com/lewis6991/gitsigns.nvim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2026:5:
```
     |
2026 |     meta.homepage = "https://github.com/udalov/kotlin-vim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2146:5:
```
     |
2146 |     meta.homepage = "https://github.com/ptzz/lf.vim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2242:5:
```
     |
2242 |     meta.homepage = "https://github.com/nvim-lua/lsp-status.nvim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2254:5:
```
     |
2254 |     meta.homepage = "https://github.com/nvim-lua/lsp_extensions.nvim/";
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

Near pkgs/misc/vim-plugins/generated.nix:2290:5:
```
     |
2290 |     meta.homepage = "https://github.com/hoob3rt/lualine.nvim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:267:5:
```
    |
267 |     meta.homepage = "https://github.com/romgrk/barbar.nvim/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2806:5:
```
     |
2806 |     meta.homepage = "https://github.com/preservim/nerdcommenter/";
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

Near pkgs/misc/vim-plugins/generated.nix:2974:5:
```
     |
2974 |     meta.homepage = "https://github.com/sakhnik/nvim-gdb/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2998:5:
```
     |
2998 |     meta.homepage = "https://github.com/kevinhwang91/nvim-hlslens/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3034:5:
```
     |
3034 |     meta.homepage = "https://github.com/kosayoda/nvim-lightbulb/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3046:5:
```
     |
3046 |     meta.homepage = "https://github.com/neovim/nvim-lspconfig/";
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

Near pkgs/misc/vim-plugins/generated.nix:3106:5:
```
     |
3106 |     meta.homepage = "https://github.com/kyazdani42/nvim-tree.lua/";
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

Near pkgs/misc/vim-plugins/generated.nix:3130:5:
```
     |
3130 |     meta.homepage = "https://github.com/romgrk/nvim-treesitter-context/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3154:5:
```
     |
3154 |     meta.homepage = "https://github.com/nvim-treesitter/nvim-treesitter-textobjects/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3178:5:
```
     |
3178 |     meta.homepage = "https://github.com/kyazdani42/nvim-web-devicons/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3238:5:
```
     |
3238 |     meta.homepage = "https://github.com/Th3Whit3Wolf/one-nvim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3298:5:
```
     |
3298 |     meta.homepage = "https://github.com/wbthomason/packer.nvim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3382:5:
```
     |
3382 |     meta.homepage = "https://github.com/nvim-treesitter/playground/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3671:5:
```
     |
3671 |     meta.homepage = "https://github.com/rust-lang/rust.vim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:399:5:
```
    |
399 |     meta.homepage = "https://github.com/ms-jpq/chadtree/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:4056:5:
```
     |
4056 |     meta.homepage = "https://github.com/preservim/tagbar/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:4394:5:
```
     |
4394 |     meta.homepage = "https://github.com/vifm/vifm.vim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:4658:5:
```
     |
4658 |     meta.homepage = "https://github.com/vim-airline/vim-airline/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:4694:5:
```
     |
4694 |     meta.homepage = "https://github.com/hsanson/vim-android/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:507:5:
```
    |
507 |     meta.homepage = "https://github.com/antoinemadec/coc-fzf/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:5570:5:
```
     |
5570 |     meta.homepage = "https://github.com/voldikss/vim-floaterm/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:5618:5:
```
     |
5618 |     meta.homepage = "https://github.com/tpope/vim-fugitive/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:5690:5:
```
     |
5690 |     meta.homepage = "https://github.com/airblade/vim-gitgutter/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:5738:5:
```
     |
5738 |     meta.homepage = "https://github.com/fatih/vim-go/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:5846:5:
```
     |
5846 |     meta.homepage = "https://github.com/jvirtanen/vim-hcl/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:628:5:
```
    |
628 |     meta.homepage = "https://github.com/tzachar/compe-tabnine/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:6869:5:
```
     |
6869 |     meta.homepage = "https://github.com/vim-pandoc/vim-pandoc-syntax/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:7157:5:
```
     |
7157 |     meta.homepage = "https://github.com/racer-rust/vim-racer/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:7181:5:
```
     |
7181 |     meta.homepage = "https://github.com/tpope/vim-ragtag/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:736:5:
```
    |
736 |     meta.homepage = "https://github.com/whonore/Coqtail/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:7469:5:
```
     |
7469 |     meta.homepage = "https://github.com/bohlender/vim-smt2/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:7541:5:
```
     |
7541 |     meta.homepage = "https://github.com/CoatiSoftware/vim-sourcetrail/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:75:5:
```
   |
75 |     meta.homepage = "https://github.com/dense-analysis/ale/";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:7722:5:
```
     |
7722 |     meta.homepage = "https://github.com/vim-test/vim-test/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:7986:5:
```
     |
7986 |     meta.homepage = "https://github.com/mg979/vim-visual-multi/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:8275:5:
```
     |
8275 |     meta.homepage = "https://github.com/puremourning/vimspector/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:8299:5:
```
     |
8299 |     meta.homepage = "https://github.com/preservim/vimux/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:8335:5:
```
     |
8335 |     meta.homepage = "https://github.com/liuchengxu/vista.vim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:8456:5:
```
     |
8456 |     meta.homepage = "https://github.com/HerringtonDarkholme/yats.vim/";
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
