From: "nvmd" <nvmd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Raspberry Pi 5 support
Date: Fri, 11 Apr 2025 17:03:04 +0000
Message-ID: <260754.c2797503311@nixpkgs.nixlore.dev>
In-Reply-To: <260754@nixpkgs.nixlore.dev>
References: <260754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260754#issuecomment-2797503311
X-GitHub-Login: nvmd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@insipx I've been maintaining https://github.com/nvmd/nixos-raspberrypi for a long time already along with cachix caches, because of some of the issues mentioned in nix-community/raspberry-pi-nix#134 as well as many others, which are important for the setup I had to use it in (inability to use with `nixos-anywhere`, for example).

That said, I didn't actually mean to announce it yet, because there are still places which I'd rather see more polished.
It works though, so I guess its in the public interest now to know about this opportunity as well.
It's meant to be used in the style of `nixos-hardware`, which shouldn't be hard for beginners to understand looking at the example.
