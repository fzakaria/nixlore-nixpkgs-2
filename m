From: "miangraham" <miangraham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Tue, 14 Jan 2025 19:16:30 +0000
Message-ID: <260754.c2590915624@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2590915624
X-GitHub-Login: miangraham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `raspberry-pi-nix` forked `sd-image.nix`, so it's actually [this](https://github.com/nix-community/raspberry-pi-nix/blob/master/sd-image/sd-image.nix) that's building the image.

Oops, you're correct. That version is still [doing the thing](https://github.com/nix-community/raspberry-pi-nix/blob/master/sd-image/sd-image.nix#L253).
