From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add additional vim plugins
Date: Thu, 18 Feb 2021 13:55:42 +0000
Message-ID: <113598.c781360093@nixpkgs.nixlore.dev>
In-Reply-To: <113598@nixpkgs.nixlore.dev>
References: <113598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113598#issuecomment-781360093
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113598` at 0edae146 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vimPlugins.vim-clap <https://gist.github.com/7bd2cf7eb8a2641679c865158c9504e8>

  58 packages built:

- spacevim <https://gist.github.com/876d791654f5051bc510c16f392a5379>
- vimPlugins.Coqtail <https://gist.github.com/cc35cacc4e227199b00b11958f1bf197>
- vimPlugins.ale <https://gist.github.com/abaed3018da7cd3e268be529ac8f81cf>
- vimPlugins.ansible-vim <https://gist.github.com/30fc23f12e10996558f13d01a80d5e56>
- vimPlugins.barbar-nvim <https://gist.github.com/273079458d7ef8de7c4a3b45123f109b>
- vimPlugins.chadtree <https://gist.github.com/fbd08881e72a55ad99575d43a05a5128>
- vimPlugins.coc-fzf <https://gist.github.com/ab3b1d4bdb3514e4f5c645a09b9a2f40>
- vimPlugins.compe-tabnine <https://gist.github.com/b3b2b2a01716a5571c1344ffe51c4874>
- vimPlugins.csv-vim <https://gist.github.com/dad40971cb4e18d6b20a049fa7193a8f>
- vimPlugins.denite-nvim <https://gist.github.com/a95cb70d6f18d8b47063d00579c3ecb1>
- vimPlugins.galaxyline-nvim <https://gist.github.com/0ec6debe5625b93bea59a0b71d3533cd>
- vimPlugins.git-messenger-vim <https://gist.github.com/50bcf2ade5b804349989d4d3ce6a88bb>
- vimPlugins.gitsigns-nvim <https://gist.github.com/0e24402b1e46e1e1a936865e790a6bd9>
- vimPlugins.kotlin-vim <https://gist.github.com/8c6cf7f2e44894a7b427461c0313349c>
- vimPlugins.lf-vim <https://gist.github.com/960829f332437f207d7a4621e9a25cfc>
- vimPlugins.lsp-status-nvim <https://gist.github.com/cbe50d2db9c82fda616f91f8d21efff3>
- vimPlugins.lsp_extensions-nvim <https://gist.github.com/28577a6351f53171983604f45ff4045c>
- vimPlugins.lspsaga-nvim <https://gist.github.com/dd22bcee498f6e530fd1dc0f8e20019e>
- vimPlugins.lualine-nvim <https://gist.github.com/460ca364f82cafdff7468bdcceb84627>
- vimPlugins.neocomplete-vim <https://gist.github.com/2a6a7de16aba0e1ed797bfee184fa042>
- vimPlugins.nerdcommenter <https://gist.github.com/9e298f3355b122e6fb291d4ad4277bed>
- vimPlugins.nvim-compe <https://gist.github.com/5d42af4c68c959db4edc79400cf933b1>
- vimPlugins.nvim-gdb <https://gist.github.com/c71023238f92adbe8b4556aaa5db29b8>
- vimPlugins.nvim-hlslens <https://gist.github.com/3274b6e1a8e2e9484b4ecc97aecd9245>
- vimPlugins.nvim-lightbulb <https://gist.github.com/0b0c46c0871ca23d9c3b198b106fc6fa>
- vimPlugins.nvim-lspconfig <https://gist.github.com/5140e326029324c58b94c1e3fe817283>
- vimPlugins.nvim-peekup <https://gist.github.com/aa91822d2a02f82b278e8a408b29497e>
- vimPlugins.nvim-tree-lua <https://gist.github.com/b99247d1a7b88d851c5f4dde0a62090e>
- vimPlugins.nvim-treesitter <https://gist.github.com/89e8d7043b2d9c3e0bdf11ad8f00f0b3>
- vimPlugins.nvim-treesitter-context <https://gist.github.com/0499f14b2f6aacc97e717635daa58318>
- vimPlugins.nvim-treesitter-textobjects <https://gist.github.com/71b5c2d9c5e632a1457b04a7e61c1ee7>
- vimPlugins.nvim-web-devicons <https://gist.github.com/ba81da492fd531e27aa5e9efe82cae42>
- vimPlugins.one-nvim <https://gist.github.com/29f7b8a9baad3f99569e78271dbed509>
- vimPlugins.packer-nvim <https://gist.github.com/c4f092f940decf3a23325176a3fdbac1>
- vimPlugins.playground <https://gist.github.com/c59126c110585df364b5cc63eb0fe125>
- vimPlugins.rust-vim <https://gist.github.com/bf64f217c6ca0f6ef116391efd4820ae>
- vimPlugins.sonokai <https://gist.github.com/f4b2e3bb1599513dcf8d3d75698cee9e>
- vimPlugins.tagbar <https://gist.github.com/5c65675fd4217df58aea93ab809be3f1>
- vimPlugins.vim-airline <https://gist.github.com/90da3807593e033dd5002852199e8514>
- vimPlugins.vim-android <https://gist.github.com/dc512039c61b7e85b4329c5932b28dfd>
- vimPlugins.vim-floaterm <https://gist.github.com/0122d71932d346983d4bfacc3abf9f36>
- vimPlugins.vim-fugitive <https://gist.github.com/590d230b3ded2c9a14fe8484794b3a61>
- vimPlugins.vim-gitgutter <https://gist.github.com/ad3951d02ab1a205ee29cc83d7a759c2>
- vimPlugins.vim-go <https://gist.github.com/9130cfe1d63efd5545127f0a962b2bd1>
- vimPlugins.vim-gruvbox8 <https://gist.github.com/6e50416a7d97d6bf02ab43a83051f584>
- vimPlugins.vim-hcl <https://gist.github.com/38fdbba87a727b849a19eac6e150d877>
- vimPlugins.vim-pandoc-syntax <https://gist.github.com/27942c1093e6a4e065675fc794b17121>
- vimPlugins.vim-racer <https://gist.github.com/d2f18c4b3f6605f26f93a71a42b2e3a2>
- vimPlugins.vim-ragtag <https://gist.github.com/efbb17a453523dada9cc310595f8db26>
- vimPlugins.vim-smt2 <https://gist.github.com/63ef687f4d13c678260b4cf7a7e9f111>
- vimPlugins.vim-sourcetrail <https://gist.github.com/3c7a1749d808421e99cc521646d1a725>
- vimPlugins.vim-startuptime <https://gist.github.com/c8c42ca188538aecb872777752a63206>
- vimPlugins.vim-test <https://gist.github.com/933e0f0c78e3f40aba7dcffa82a84d21>
- vimPlugins.vim-visual-multi <https://gist.github.com/d794f4926e0cedc8cbeb6439ff0532c6>
- vimPlugins.vimspector <https://gist.github.com/367b0ff1d541e4324b6a32560620c112>
- vimPlugins.vimux <https://gist.github.com/c2987e44232c50b269fe4bbc84e64056>
- vimPlugins.vista-vim <https://gist.github.com/5f32a6fc9add084e166cd36c3cfad0b0>
- vimPlugins.yats-vim <https://gist.github.com/adabf43453d97880cbd3b60125f793ff>

  114 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:111:5:
```
    |
111 |     meta.homepage = "https://github.com/pearofducks/ansible-vim/";
    |     ^
```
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

Near pkgs/misc/vim-plugins/generated.nix:2638:5:
```
     |
2638 |     meta.homepage = "https://github.com/Shougo/neocomplete.vim/";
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

Near pkgs/misc/vim-plugins/generated.nix:3827:5:
```
     |
3827 |     meta.homepage = "https://github.com/sainnhe/sonokai/";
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

Near pkgs/misc/vim-plugins/generated.nix:4068:5:
```
     |
4068 |     meta.homepage = "https://github.com/preservim/tagbar/";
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

Near pkgs/misc/vim-plugins/generated.nix:5786:5:
```
     |
5786 |     meta.homepage = "https://github.com/lifepillar/vim-gruvbox8/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:5858:5:
```
     |
5858 |     meta.homepage = "https://github.com/jvirtanen/vim-hcl/";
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

Near pkgs/misc/vim-plugins/generated.nix:6881:5:
```
     |
6881 |     meta.homepage = "https://github.com/vim-pandoc/vim-pandoc-syntax/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:7169:5:
```
     |
7169 |     meta.homepage = "https://github.com/racer-rust/vim-racer/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:7193:5:
```
     |
7193 |     meta.homepage = "https://github.com/tpope/vim-ragtag/";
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

Near pkgs/misc/vim-plugins/generated.nix:7481:5:
```
     |
7481 |     meta.homepage = "https://github.com/bohlender/vim-smt2/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:7553:5:
```
     |
7553 |     meta.homepage = "https://github.com/CoatiSoftware/vim-sourcetrail/";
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

Near pkgs/misc/vim-plugins/generated.nix:7601:5:
```
     |
7601 |     meta.homepage = "https://github.com/dstein64/vim-startuptime/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:7746:5:
```
     |
7746 |     meta.homepage = "https://github.com/vim-test/vim-test/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:784:5:
```
    |
784 |     meta.homepage = "https://github.com/chrisbra/csv.vim/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:8010:5:
```
     |
8010 |     meta.homepage = "https://github.com/mg979/vim-visual-multi/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:8299:5:
```
     |
8299 |     meta.homepage = "https://github.com/puremourning/vimspector/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:8323:5:
```
     |
8323 |     meta.homepage = "https://github.com/preservim/vimux/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:8359:5:
```
     |
8359 |     meta.homepage = "https://github.com/liuchengxu/vista.vim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:8480:5:
```
     |
8480 |     meta.homepage = "https://github.com/HerringtonDarkholme/yats.vim/";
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

Near pkgs/misc/vim-plugins/generated.nix:111:5:
```
    |
111 |     meta.homepage = "https://github.com/pearofducks/ansible-vim/";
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

Near pkgs/misc/vim-plugins/generated.nix:2638:5:
```
     |
2638 |     meta.homepage = "https://github.com/Shougo/neocomplete.vim/";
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

Near pkgs/misc/vim-plugins/generated.nix:3827:5:
```
     |
3827 |     meta.homepage = "https://github.com/sainnhe/sonokai/";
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

Near pkgs/misc/vim-plugins/generated.nix:4068:5:
```
     |
4068 |     meta.homepage = "https://github.com/preservim/tagbar/";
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

Near pkgs/misc/vim-plugins/generated.nix:5786:5:
```
     |
5786 |     meta.homepage = "https://github.com/lifepillar/vim-gruvbox8/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:5858:5:
```
     |
5858 |     meta.homepage = "https://github.com/jvirtanen/vim-hcl/";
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

Near pkgs/misc/vim-plugins/generated.nix:6881:5:
```
     |
6881 |     meta.homepage = "https://github.com/vim-pandoc/vim-pandoc-syntax/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:7169:5:
```
     |
7169 |     meta.homepage = "https://github.com/racer-rust/vim-racer/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:7193:5:
```
     |
7193 |     meta.homepage = "https://github.com/tpope/vim-ragtag/";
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

Near pkgs/misc/vim-plugins/generated.nix:7481:5:
```
     |
7481 |     meta.homepage = "https://github.com/bohlender/vim-smt2/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:7553:5:
```
     |
7553 |     meta.homepage = "https://github.com/CoatiSoftware/vim-sourcetrail/";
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

Near pkgs/misc/vim-plugins/generated.nix:7601:5:
```
     |
7601 |     meta.homepage = "https://github.com/dstein64/vim-startuptime/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:7746:5:
```
     |
7746 |     meta.homepage = "https://github.com/vim-test/vim-test/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:784:5:
```
    |
784 |     meta.homepage = "https://github.com/chrisbra/csv.vim/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:8010:5:
```
     |
8010 |     meta.homepage = "https://github.com/mg979/vim-visual-multi/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:8299:5:
```
     |
8299 |     meta.homepage = "https://github.com/puremourning/vimspector/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:8323:5:
```
     |
8323 |     meta.homepage = "https://github.com/preservim/vimux/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:8359:5:
```
     |
8359 |     meta.homepage = "https://github.com/liuchengxu/vista.vim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:8480:5:
```
     |
8480 |     meta.homepage = "https://github.com/HerringtonDarkholme/yats.vim/";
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
--------

Result of `nixpkgs-review pr 113598` at ab3d9501 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- spacevim <https://gist.github.com/1f449005fcd035dd2cf3b8460c0ea912>
- vimPlugins.vim-clap <https://gist.github.com/c5e71ddd7fb3ab62c59263ab6b7ce317>

  2 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/overrides.nix:739:5:
```
    |
739 |     meta.platforms = lib.platforms.all;
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/overrides.nix:739:5:
```
    |
739 |     meta.platforms = lib.platforms.all;
    |     ^
```
