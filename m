From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd initrd doesn't restore backlight levels
Date: Tue, 21 Jun 2022 09:41:50 +0000
Message-ID: <178345.c1161511732@nixpkgs.nixlore.dev>
In-Reply-To: <178345@nixpkgs.nixlore.dev>
References: <178345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178345#issuecomment-1161511732
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That didn't do it, nor with `boot.initrd.kernelModules` (in fact I [had that already](https://github.com/NixOS/nixos-hardware/blob/f9d8dff4e621f2d7f2b84d9e84bc6359715f971c/common/gpu/amd/default.nix#L4)).
