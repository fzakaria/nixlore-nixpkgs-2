From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: create xkb option by default
Date: Sat, 14 Oct 2023 01:17:25 +0000
Message-ID: <260779.c1762461025@nixpkgs.nixlore.dev>
In-Reply-To: <260779@nixpkgs.nixlore.dev>
References: <260779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260779#issuecomment-1762461025
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any use to this being a submodule? The options could have just been prefixed with `xkb`. I mean, like in [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/pdns-recursor.nix?rgh-link-date=2023-10-13T06%3A56%3A38Z#L32).


No reason, I think we both just forgot that was possible.

https://github.com/NixOS/nixpkgs/pull/260975
