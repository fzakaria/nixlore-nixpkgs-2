From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: neovim 0.5.0 fails to build
Date: Tue, 14 Sep 2021 20:59:59 +0000
Message-ID: <137829.c919508697@nixpkgs.nixlore.dev>
In-Reply-To: <137829@nixpkgs.nixlore.dev>
References: <137829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137829#issuecomment-919508697
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix build -f channel:nixos-unstable neovim neovim-unwrapped` work fine so it's probably sthg wrong in your config
