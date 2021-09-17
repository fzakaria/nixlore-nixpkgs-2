From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.futhark-vim: init at 2021-08-24
Date: Fri, 17 Sep 2021 13:06:57 +0000
Message-ID: <138265.c921782126@nixpkgs.nixlore.dev>
In-Reply-To: <138265@nixpkgs.nixlore.dev>
References: <138265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138265#issuecomment-921782126
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vimPlugins.vim-clap` failed to build, can you update its `cargoSha256` in `overrides.nix`?
https://github.com/NixOS/nixpkgs/blob/2f73bd77ed034e1a565920a1d52fb585a6ec7aa2/pkgs/misc/vim-plugins/overrides.nix#L680
