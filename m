From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fzf: build with go 1.19
Date: Sat, 01 Oct 2022 08:00:16 +0000
Message-ID: <193868.r1127499648@nixpkgs.nixlore.dev>
In-Reply-To: <193868@nixpkgs.nixlore.dev>
References: <193868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193868#pullrequestreview-1127499648
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Does fix the issue described in https://github.com/NixOS/nixpkgs/pull/193341#issuecomment-1263400022 (tested on x86_64-linux).

----
Result of `nixpkgs-review pr 193868` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  29 packages built:

- adl
- arsenal
- fishPlugins.forgit
- fishPlugins.fzf-fish
- fontpreview
- fzf
- fzf-zsh
- haskellPackages.neuron
- kakounePlugins.fzf-kak
- navi
- neuron-notes
- python310Packages.pyfzf
- python39Packages.pyfzf
- spacevim
- sway-launcher-desktop
- sysz
- tmuxPlugins.extrakto
- tmuxPlugins.tmux-fzf
- unipicker
- vimPlugins.fzf-hoogle-vim
- vimPlugins.fzf-lua
- vimPlugins.fzf-vim
- vimPlugins.fzfWrapper
- vimPlugins.telescope-zoxide
- vimPlugins.vim-fzf-coauthorship
- vimPlugins.zoxide-vim
- xmloscopy
- ytfzf
- zoxide

Reviewed-by: kilianar <kilianar@users.noreply.github.com>
