From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins: add aerial-nvim, telescope-fzf-native-nvim
Date: Tue, 20 Jul 2021 23:45:22 +0000
Message-ID: <130490.c883776408@nixpkgs.nixlore.dev>
In-Reply-To: <130490@nixpkgs.nixlore.dev>
References: <130490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130490#issuecomment-883776408
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like something is missing
```
|| E5113: Error while calling lua chunk: .../start/telescope-nvim/lua/telescope/_extensions/init.lua:11: This extension doesn't exist or is not installed: fzf
|| ...pack/nix/start/telescope-fzf-native-nvim/lua/fzf_lib.lua:11: /nix/store/83jg8k5li15s13n5pwlv01kcvvlgirr8-vim-pack-dir/pack/nix/start/telescope-fzf-native-nvim/lua/../build/libfzf.so: cannot open shared object file: No such file or directory
```
