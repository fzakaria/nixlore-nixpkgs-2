From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] anki: more no-op exp cleanup
Date: Wed, 17 Jun 2020 23:57:27 +0000
Message-ID: <90368.rc441895668@nixpkgs.nixlore.dev>
In-Reply-To: <90368.rc441516058@nixpkgs.nixlore.dev>
References: <90368@nixpkgs.nixlore.dev> <90368.rc441516058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90368#discussion_r441895668
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/anki/default.nix b/pkgs/games/anki/default.nix
> @@ -31,7 +31,7 @@
>  
>  let
>    # when updating, also update rev-manual to a recent version of
> -  # https://github.com/dae/ankidocs
> +  # https://github.com/ankitects/ankidocs

Oops, it's https://github.com/ankitects/anki-docs now, with a dash on the RHS.
