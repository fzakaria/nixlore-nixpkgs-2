From: "Asqiir" <Asqiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sd-image-aarch64 should respect boot.loader.raspberrypi.* options
Date: Wed, 17 Apr 2024 20:59:06 +0000
Message-ID: <146199.c2062319549@nixpkgs.nixlore.dev>
In-Reply-To: <146199@nixpkgs.nixlore.dev>
References: <146199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146199#issuecomment-2062319549
X-GitHub-Login: Asqiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For anybody finding this in the future: The option is (currently) called `boot.kernelPackages` and you can find available options at [the linux kernel wiki page of nixos](https://nixos.wiki/wiki/Linux_Kernel).
