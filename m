From: "fgaz" <fgaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coloursum: 0.2.0 -> 0.3.0
Date: Mon, 14 Aug 2023 14:26:49 +0000
Message-ID: <249025.c1677425099@nixpkgs.nixlore.dev>
In-Reply-To: <249025@nixpkgs.nixlore.dev>
References: <249025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249025#issuecomment-1677425099
X-GitHub-Login: fgaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not that hard once you find a similar module to ~~copy~~ learn from :)

If you want to take on the task, [from a quick search](https://search.nixos.org/options?channel=unstable&sort=relevance&query=programs.*.enable), [thefuck](https://github.com/NixOS/nixpkgs/blob/100a1550b0e7a64b960c625b656f9229bdef5f87/nixos/modules/programs/thefuck.nix) (I swear, it's the first that I found) seems similar enough. Have also a look at [the relevant section in the NixOS manual](https://nixos.org/manual/nixos/stable/index.html#sec-writing-modules).
