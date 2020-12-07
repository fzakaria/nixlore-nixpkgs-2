From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.lens-vim: init at 2020-04-24
Date: Mon, 07 Dec 2020 15:57:48 +0000
Message-ID: <105810.c740007985@nixpkgs.nixlore.dev>
In-Reply-To: <105810@nixpkgs.nixlore.dev>
References: <105810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105810#issuecomment-740007985
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

upstream is now broken
```
  E154: Duplicate tag "g:lens#animate" in file /nix/store/0pmg6qgp9mrj5cwwbm6yyq6haia31g2n-vimplugin-lens-vim-2020-04-24/share/vim-plugins/lens-vim/doc/lens.txtFailed to build help tags!
cannot build derivation '/nix/store/662vpbk71xczhjn1v71crhkh0v3vnca9-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/662vpbk71xczhjn1v71crhkh0v3vnca9-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/105810
1 package failed to build:
vimPlugins.lens-vim
```
