From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosdepth: 0.3.1 -> 0.3.2
Date: Thu, 29 Jul 2021 13:56:20 +0000
Message-ID: <131627.rc679175446@nixpkgs.nixlore.dev>
In-Reply-To: <131627.patch.d885373469da@nixpkgs.nixlore.dev>
References: <131627@nixpkgs.nixlore.dev> <131627.patch.d885373469da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131627#discussion_r679175446
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/mosdepth/default.nix b/pkgs/applications/science/biology/mosdepth/default.nix
> @@ -17,13 +17,13 @@ let
> [...]
> +  version = "0.3.2";
>  
>    src = fetchFromGitHub {
>      owner = "brentp";
>      repo = "mosdepth";
>      rev = "v${version}";
> -    sha256 = "1kcrvamrafz1m0s7mlbhaay8jyg97l1w37p6syl36r2m1plmwxjd";
> +    sha256 = "sha256-uui4yC7ok+pvbXVKfBVsAarH40fnH4fnP8P4uzOqztQ=";

that is fine for now.
