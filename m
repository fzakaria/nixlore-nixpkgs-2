From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Linux (RISCV)
Date: Fri, 02 Jun 2023 12:20:50 +0000
Message-ID: <235526.c1573648065@nixpkgs.nixlore.dev>
In-Reply-To: <235526@nixpkgs.nixlore.dev>
References: <235526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235526#issuecomment-1573648065
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to have the source to https://github.com/codehub8/nixos-hardware/blob/ecf03079a0e9f8bf3f5c0b5839c882b3c564a567/microchip/common/bsp/linux-icicle-kit.nix#L23-L27, otherwise all I can say is that `nixpkgs#legacyPackages.x86_64-linux.pkgsCross.riscv64.linux_hardened` builds
