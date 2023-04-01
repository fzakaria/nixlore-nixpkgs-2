From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: neovim-nightly
Date: Sat, 01 Apr 2023 21:01:55 +0000
Message-ID: <224261.c1493120221@nixpkgs.nixlore.dev>
In-Reply-To: <224261@nixpkgs.nixlore.dev>
References: <224261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224261#issuecomment-1493120221
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we can't provide dev version for software in nixpkgs, it doesn't scale. You can use https://github.com/nix-community/neovim-nightly-overlay or neovim's flake check https://nixos.wiki/wiki/Neovim#Tips_and_tricks
