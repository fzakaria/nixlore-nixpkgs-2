From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bcachefs patches no longer apply on linuxPackages_latest (6.1.6+)
Date: Sun, 29 Jan 2023 08:42:48 +0000
Message-ID: <212086.c1407600519@nixpkgs.nixlore.dev>
In-Reply-To: <212086@nixpkgs.nixlore.dev>
References: <212086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212086#issuecomment-1407600519
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am now maintaining a functional package for bcachefs in [disko](https://github.com/nix-community/disko), where I need to maintain it for testing anyway. Here is a usage example: https://github.com/Mic92/dotfiles/blob/a98d31df9a408d191bcdcd2b9260b9b9e232ed29/nixos/flake-module.nix#L165
