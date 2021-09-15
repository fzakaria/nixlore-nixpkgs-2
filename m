From: "shaunsingh" <shaunsingh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway-borders
Date: Wed, 15 Sep 2021 20:21:59 +0000
Message-ID: <134334.c920349156@nixpkgs.nixlore.dev>
In-Reply-To: <134334@nixpkgs.nixlore.dev>
References: <134334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/134334#issuecomment-920349156
X-GitHub-Login: shaunsingh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ended up making an overlay to replace sway-unwrapped with sway-borders (from git) for now. It handles the meson dependency as well, you can take a look at my dotfiles repo (~/nixos/overlays/flake.nix) for the solution
