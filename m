From: "helium18" <helium18@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gh-eco: init 0.1.0
Date: Wed, 01 Jun 2022 17:07:44 +0000
Message-ID: <175699.c1143888055@nixpkgs.nixlore.dev>
In-Reply-To: <175699@nixpkgs.nixlore.dev>
References: <175699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175699#issuecomment-1143888055
X-GitHub-Login: helium18
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I was referring to the source of other go modules like [skate](https://github.com/NixOS/nixpkgs/blob/nixos-unstable/pkgs/applications/misc/skate/default.nix#L21) and [glow](https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/applications/editors/glow/default.nix#L21) for example (both of which are built with [charm.sh](https://charm.sh/) and gh-eco is built with charm.sh as well), therefore I assumed that they needed this flag

I'll remove it if that's the case :+1:
