From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hasura: 1.2.1 -> 1.3.1-beta.1
Date: Sat, 22 Aug 2020 15:43:26 +0000
Message-ID: <95369.rc475102683@nixpkgs.nixlore.dev>
In-Reply-To: <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
References: <95369@nixpkgs.nixlore.dev> <95369.patch.a29ed35bc7af@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95369#discussion_r475102683
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/haskell/hasura/pg-client/default.nix b/pkgs/development/misc/haskell/hasura/pg-client/default.nix
> @@ -27,4 +27,4 @@ mkDerivation {
>    ];
>    homepage = "https://github.com/hasura/platform";
>    license = stdenv.lib.licenses.bsd3;
> -}
> +  }

huh?
