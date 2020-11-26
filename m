From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: 7.1.1 -> core@2020.4.2
Date: Thu, 26 Nov 2020 02:00:12 +0000
Message-ID: <103251.rc530731116@nixpkgs.nixlore.dev>
In-Reply-To: <103251.patch.d6678ac9b419@nixpkgs.nixlore.dev>
References: <103251@nixpkgs.nixlore.dev> <103251.patch.d6678ac9b419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103251#discussion_r530731116
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/insomnia/default.nix b/pkgs/development/web/insomnia/default.nix
> @@ -16,12 +16,11 @@ let
>    ];
>  in stdenv.mkDerivation rec {
>    pname = "insomnia";
> -  version = "7.1.1";
> -
> +  version = "2020.4.2";

```suggestion
  version = "2020.4.2";

```
last nitpick
