From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redmine: 4.1.1 -> 4.1.2
Date: Sat, 24 Apr 2021 03:03:30 +0000
Message-ID: <120475.rc619571343@nixpkgs.nixlore.dev>
In-Reply-To: <120475.rc619560672@nixpkgs.nixlore.dev>
References: <120475@nixpkgs.nixlore.dev> <120475.rc619560672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120475#discussion_r619571343
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/redmine/gemset.nix b/pkgs/applications/version-management/redmine/gemset.nix
> @@ -870,9 +881,9 @@
> [...]
> -      sha256 = "1g0bw2qcl48fxawrdf68l229508z53mrqisavji2lkxzv4w4j2pp";
> +      sha256 = "0qzr5j1a1cafv81ib3i51qyl8jnmwdxlqi3kbiraldzpbjh4ln9h";
>        type = "gem";
>      };
> -    version = "0.9.24";
> +    version = "0.9.26";
>    };
>  }

Oops... forgot about [that](https://github.com/nix-community/bundix/pull/78). Thanks!
