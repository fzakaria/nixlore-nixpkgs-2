From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add vim plugins
Date: Sat, 20 Feb 2021 13:00:20 +0000
Message-ID: <113773.c782644226@nixpkgs.nixlore.dev>
In-Reply-To: <113773@nixpkgs.nixlore.dev>
References: <113773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113773#issuecomment-782644226
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113773` at 5edc7229 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built:

- spacevim <https://gist.github.com/b0de9a9d1acb0eb022ac1a2a338ee8dd>
- vimPlugins.indent-guides-nvim <https://gist.github.com/951200fd9d1189837d8ca75bb7fe9f5b>
- vimPlugins.nvim-colorizer <https://gist.github.com/198d0957c5154fe3e9313f9e241d952d>
- vimPlugins.nvim-lspfuzzy <https://gist.github.com/6db190eeefe4597ca4559c52112b41d7>

  6 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:1881:5:
```
     |
1881 |     meta.homepage = "https://github.com/glepnir/indent-guides.nvim/";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:2950:5:
```
     |
2950 |     meta.homepage = "https://github.com/norcalli/nvim-colorizer.lua";
     |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/vim-plugins/generated.nix:3082:5:
```
     |
3082 |     meta.homepage = "https://github.com/ojroques/nvim-lspfuzzy/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:1881:5:
```
     |
1881 |     meta.homepage = "https://github.com/glepnir/indent-guides.nvim/";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:2950:5:
```
     |
2950 |     meta.homepage = "https://github.com/norcalli/nvim-colorizer.lua";
     |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/vim-plugins/generated.nix:3082:5:
```
     |
3082 |     meta.homepage = "https://github.com/ojroques/nvim-lspfuzzy/";
     |     ^
```
