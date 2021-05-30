From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] Haskell updates
Date: Sun, 30 May 2021 09:21:42 +0000
Message-ID: <123682.rc642047015@nixpkgs.nixlore.dev>
In-Reply-To: <123682.patch.2451208b1bf3@nixpkgs.nixlore.dev>
References: <123682@nixpkgs.nixlore.dev> <123682.patch.2451208b1bf3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123682#discussion_r642047015
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/HACKING.md b/pkgs/development/haskell-modules/HACKING.md
> @@ -0,0 +1,270 @@
> [...]
> +
> +    However, changing other files in `./.` and regenerating the package set is encouraged.
> +    This can be done with
> +    [`regenerate-hackage-packages.sh`](../../../maintainers/scripts/haskell/regenerate-hackage-packages.sh)
> +    as described above.
> +
> +-   The Haskell team members generally hang out in the Matrix room
> +    [#haskell-space:matrix.org](https://matrix.to/#/#haskell-space:matrix.org).

Shouldn't we link `#haskell:nixos.org` directly here? My server doesn't support spaces, so I wouldn't be able to get there from the space, I think.
