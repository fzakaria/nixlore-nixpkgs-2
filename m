From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonobuoy: 0.56.13 -> 0.56.14
Date: Sat, 24 Dec 2022 11:58:57 +0000
Message-ID: <207499.rc1056806304@nixpkgs.nixlore.dev>
In-Reply-To: <207499.patch.79b2a5bb3a61@nixpkgs.nixlore.dev>
References: <207499@nixpkgs.nixlore.dev> <207499.patch.79b2a5bb3a61@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207499#discussion_r1056806304
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/sonobuoy/default.nix b/pkgs/applications/networking/cluster/sonobuoy/default.nix
> @@ -5,7 +5,7 @@ let rev = "5b97033257d0276c7b0d1b20412667a69d79261e";
>  in
>  buildGoModule rec {
>    pname = "sonobuoy";
> -  version = "0.56.13"; # Do not forget to update `rev` above
> +  version = "0.56.14"; # Do not forget to update `rev` above

Need to update the `rev` reference above.

Converting to draft.
