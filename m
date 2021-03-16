From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] vimPlugins: fix update script, fix embark-vim branch, fix vim-clap cargoSha256, add nvim-nonicons & git-blame-nvim
Date: Tue, 16 Mar 2021 16:23:33 +0000
Message-ID: <116532.c800407743@nixpkgs.nixlore.dev>
In-Reply-To: <116532@nixpkgs.nixlore.dev>
References: <116532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116532#issuecomment-800407743
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116532` at 2d58dc20 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- spacevim <https://gist.github.com/81db1b9210af4da1af1a3ae6e3ebcb4c>
- vimPlugins.vim-clap <https://gist.github.com/993ffad5d0e15bccb862f30f4e683839>

--------

Result of `nixpkgs-review pr 116532` at 2d58dc20 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  85 packages built successfully:

- spacevim <https://gist.github.com/f6ea5ca7fee2d5c55861b8b3eac31171>
- vimPlugins.Coqtail <https://gist.github.com/65c0d72efaee60c7b4c3928383d6531d>
- vimPlugins.SpaceCamp <https://gist.github.com/d3da173c7d7b0c9c64ac8defe7268f19>
- vimPlugins.ale <https://gist.github.com/978d2000051c36e03032353072ac551e>
- vimPlugins.auto-session <https://gist.github.com/252784c6a3b66f29d0b34f440acfd88e>
- vimPlugins.barbar-nvim <https://gist.github.com/e56d80714c7a7ec1681b0e3a9ef8b56c>
- vimPlugins.chadtree <https://gist.github.com/2c85493f802632136f1315af6a0294ae>
- vimPlugins.coc-fzf <https://gist.github.com/407701252f732cc355a578e99129fe6b>
- vimPlugins.coc-lua <https://gist.github.com/1dde1d2d68ac5b5d3777ef35d504c193>
- vimPlugins.coc-nvim <https://gist.github.com/11f0029026ff9b5f761de072deb4afe8>
- vimPlugins.command-t <https://gist.github.com/bffddf3475eb55ec04cff2bef1dd3271>
- vimPlugins.csv-vim <https://gist.github.com/f21cfe313b3fe474a679e0e7a265094d>
- vimPlugins.dashboard-nvim <https://gist.github.com/2863f65d9b21f383489dc9e70e64587c>
- vimPlugins.defx-nvim <https://gist.github.com/fe092878c157f4b474cad6253c4b35b8>
- vimPlugins.denite-nvim <https://gist.github.com/82bd9e9682f003c4d1688d5665f9172d>
- vimPlugins.deol-nvim <https://gist.github.com/02697850c4844c44ac37b444bcdeb710>
- vimPlugins.deoplete-fish <https://gist.github.com/84728753e44531fda4e4e25460ea4a4d>
- vimPlugins.deoplete-khard <https://gist.github.com/b4e255d57d6ec218fbd648c5f79fc69f>
- vimPlugins.deoplete-nvim <https://gist.github.com/ef01801b6fd3ae40215dc81091aa54b7>
- vimPlugins.embark-vim <https://gist.github.com/e544dcb27d07c57de161774538ea1cc2>
- vimPlugins.fern-vim <https://gist.github.com/cec062e758a688ac3c31c4345218dbe7>
- vimPlugins.fzf-vim <https://gist.github.com/ce7005cf0d560edbe1ed2d6a8c03614f>
- vimPlugins.galaxyline-nvim <https://gist.github.com/908f694c7cbbd1438c17eea5b57304a2>
- vimPlugins.gitsigns-nvim <https://gist.github.com/fc5989c15a865fa4d479b0298ac3c320>
- vimPlugins.hop-nvim <https://gist.github.com/8e58d907375d2581378294d4f8a61a5f>
- vimPlugins.kotlin-vim <https://gist.github.com/08e4fed053d203574b129d034f3ab566>
- vimPlugins.lightline-bufferline <https://gist.github.com/5861f44f631e77e75ff7875aa666cef9>
- vimPlugins.lsp-status-nvim <https://gist.github.com/69295a964e12681c3bfb9404454bf784>
- vimPlugins.lspsaga-nvim <https://gist.github.com/5835038601a36ca12f00c7ec7a98edd8>
- vimPlugins.lualine-nvim <https://gist.github.com/57c07821d3ab058f65dd0ff8a2c5f6f4>
- vimPlugins.minimap-vim <https://gist.github.com/6641d469b9f9e6341bbb2e66fbbfdd69>
- vimPlugins.neogit <https://gist.github.com/4a83f15a4ed337e1e28c08ab3071622e>
- vimPlugins.nvcode-color-schemes-vim <https://gist.github.com/691f8fed5c45df0c9f82c48bd716c4ae>
- vimPlugins.nvim-bqf <https://gist.github.com/f8fec82c200b108311949e6e33ae7843>
- vimPlugins.nvim-compe <https://gist.github.com/cd7dc4df08ece6b5fbe4a7138d93b669>
- vimPlugins.nvim-dap <https://gist.github.com/a62dce0dfdb5a24ac996d0c610300d5a>
- vimPlugins.nvim-dap-virtual-text <https://gist.github.com/3047361de5f8ac3a542268f7e4ddc9ea>
- vimPlugins.nvim-hlslens <https://gist.github.com/a1d1b208fe17a3fedff8c6012a459cee>
- vimPlugins.nvim-jdtls <https://gist.github.com/46eccf210529b56d08ed90795fad75b8>
- vimPlugins.nvim-lightbulb <https://gist.github.com/2f16e34d1c4fd9f503d173e30a9066d1>
- vimPlugins.nvim-lspconfig <https://gist.github.com/82f0845401b80bbbeac64eb3299c8d05>
- vimPlugins.nvim-lsputils <https://gist.github.com/965949b070b0e92097a0b7cf9cba5c78>
- vimPlugins.nvim-nonicons <https://gist.github.com/f2186dc2874d0819ba9ffca88673e136>
- vimPlugins.nvim-scrollview <https://gist.github.com/c3b6dd52a5a2388c2f3d72013c0af47f>
- vimPlugins.nvim-tree-lua <https://gist.github.com/1d3a1a6430e5ad862fe1b0339c97b70a>
- vimPlugins.nvim-treesitter <https://gist.github.com/66651451db76b11ecdfe907ced13a33c>
- vimPlugins.nvim-treesitter-context <https://gist.github.com/50211a3a37d1456f6fea5d4bbdffb605>
- vimPlugins.nvim-treesitter-textobjects <https://gist.github.com/0ab73c74b6ae10ccb1ef12cf4c735f19>
- vimPlugins.nvim-ts-rainbow <https://gist.github.com/c033b50f6c1376110b0e4f47e4b50e55>
- vimPlugins.nvim-web-devicons <https://gist.github.com/8e0e8766d46ce86600a26ee326c8ed34>
- vimPlugins.one-nvim <https://gist.github.com/40c9a5eeb71a2c11a4b615287f6ac02e>
- vimPlugins.packer-nvim <https://gist.github.com/a6ef144f107fe9dd9e7199c5c1a94ac9>
- vimPlugins.plenary-nvim <https://gist.github.com/6f50f0034a7b1fe250152083830bce6f>
- vimPlugins.popfix <https://gist.github.com/1d52fe7bf8df60983e0ba6c1d97372da>
- vimPlugins.sideways-vim <https://gist.github.com/3c8fd30b406b2d61fe20782c6df8d6fd>
- vimPlugins.syntastic <https://gist.github.com/7a0835bf4a091a72b925832e82b3a09f>
- vimPlugins.telescope-frecency-nvim <https://gist.github.com/e29efb1ad68e1b737ad85a2b0863669b>
- vimPlugins.telescope-nvim <https://gist.github.com/7049661d89f38143d8484352aebb86ab>
- vimPlugins.vim-abolish <https://gist.github.com/cc41b955c775cbf416514175f448c7ad>
- vimPlugins.vim-clap <https://gist.github.com/d6409b8db61769399bcebbc113bb073a>
- vimPlugins.vim-dadbod <https://gist.github.com/433a36f75c63762e597bb610db3300a5>
- vimPlugins.vim-fugitive <https://gist.github.com/c0403cb654dcd2b27bb3c29a7dfa3d07>
- vimPlugins.vim-git <https://gist.github.com/87fba3931e9ab4861efbcdf9fd6c949c>
- vimPlugins.vim-gitgutter <https://gist.github.com/e3ac82b67e67fca77991565b56328c7a>
- vimPlugins.vim-go <https://gist.github.com/e0539e0050689ddb1ed3c3ad0b55ba53>
- vimPlugins.vim-hcl <https://gist.github.com/d6fca468325c8119fd44d56bec6eae5c>
- vimPlugins.vim-lsc <https://gist.github.com/2fe3a925bd665708f93c49e8b73fb3f2>
- vimPlugins.vim-lsp <https://gist.github.com/7364840b9d5b10c4f5d963eaa4b67b50>
- vimPlugins.vim-lsp-cxx-highlight <https://gist.github.com/6a6dcc9685711c425e3c8f0f105b6e71>
- vimPlugins.vim-matchup <https://gist.github.com/4dd38fef7ec814372c12b4f19f26d167>
- vimPlugins.vim-mucomplete <https://gist.github.com/c97631a8726db0b358f3350578534060>
- vimPlugins.vim-pandoc <https://gist.github.com/85e6c97032f15a9bf50ea57c20e213b3>
- vimPlugins.vim-rails <https://gist.github.com/6fb6ddc908b9a29a627ca9ff80fcdd65>
- vimPlugins.vim-rhubarb <https://gist.github.com/f8a473360c2eac65ea29cc17811ad6db>
- vimPlugins.vim-rooter <https://gist.github.com/4ef3f8157b49d4d4c211fc4341f1ed31>
- vimPlugins.vim-snippets <https://gist.github.com/2fda41f98655a46fed8911fc4732a7e9>
- vimPlugins.vim-startify <https://gist.github.com/15bf70e2246861a0e19eb2009ec09f66>
- vimPlugins.vim-tpipeline <https://gist.github.com/7159c76f4039fbc4bdd8854e86ab76ce>
- vimPlugins.vim-twiggy <https://gist.github.com/3dbdef27b4114a470a91aa3db18a05ff>
- vimPlugins.vim-vinegar <https://gist.github.com/682779df9770e9123deb2761928b16ea>
- vimPlugins.vim-wayland-clipboard <https://gist.github.com/38a2507ce6296f61011d550c7f177ca6>
- vimPlugins.vimsence <https://gist.github.com/3ff70b0a289cd7145de25ed13f6aee89>
- vimPlugins.vimspector <https://gist.github.com/1ff6aafbda4f97262e636a08a886c9db>
- vimPlugins.vimtex <https://gist.github.com/dd4817d311589919c3ceaa5c6742c250>
- vimPlugins.zephyr-nvim <https://gist.github.com/6a505fffb6daabb294ae647411cf5544>
