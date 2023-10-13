From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/x11: create xkb option by default
Date: Fri, 13 Oct 2023 06:56:38 +0000
Message-ID: <260779.c1761002518@nixpkgs.nixlore.dev>
In-Reply-To: <260779@nixpkgs.nixlore.dev>
References: <260779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260779#issuecomment-1761002518
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there any use to this being a submodule? The options could have just been prefixed with `xkb`.
I mean, like in [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/networking/pdns-recursor.nix#L32).
