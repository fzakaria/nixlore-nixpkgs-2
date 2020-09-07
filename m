From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] nixos/cinnamon: init
Date: Mon, 07 Sep 2020 23:37:35 +0000
Message-ID: <97256.c688541656@nixpkgs.nixlore.dev>
In-Reply-To: <97256@nixpkgs.nixlore.dev>
References: <97256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97256#issuecomment-688541656
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There's a path to the onboard theme in the mint-artwork override that isn't patched right
> theme='/nix/store/bxv49xfvc0m5kxbrd03bsl4hj5xr0j5p-mint-artwork-1.4.3/share/mint-artwork/onboard/Nightshade.theme'
> that belongs to onboard

Turns out this does exist. It seems they changed the Nightshade theme from onboard in an almost imperceptible  way. I guess too little for us to care about.
