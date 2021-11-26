From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] De-lint lib/tests scripts
Date: Fri, 26 Nov 2021 01:25:40 +0000
Message-ID: <147412.c979584616@nixpkgs.nixlore.dev>
In-Reply-To: <147412@nixpkgs.nixlore.dev>
References: <147412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147412#issuecomment-979584616
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you lint the shell scripts in https://github.com/NixOS/nixpkgs/tree/master/nixos/modules/installer/tools and https://github.com/NixOS/nixpkgs/blob/master/pkgs/os-specific/linux/nixos-rebuild/nixos-rebuild.sh

For sure! If you have any other specific scripts in mind, please let me know. I was just getting started on `pkgs/stdenv/generic/builder.sh` (after reading a bunch of https://ianthehenry.com/posts/how-to-learn-nix/), which I figure has a 95% chance of breaking stuff in interesting, possibly bug-revealing ways. :grin:
