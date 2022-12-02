From: "ghuntley" <ghuntley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] headscale: 0.16.4 -> 0.17.0
Date: Fri, 02 Dec 2022 22:43:51 +0000
Message-ID: <204191.rc1038606801@nixpkgs.nixlore.dev>
In-Reply-To: <204191.patch.b3c6611849a9@nixpkgs.nixlore.dev>
References: <204191@nixpkgs.nixlore.dev> <204191.patch.b3c6611849a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204191#discussion_r1038606801
X-GitHub-Login: ghuntley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/headscale/default.nix b/pkgs/servers/headscale/default.nix
> @@ -2,7 +2,7 @@
>  
>  buildGoModule rec {
>    pname = "headscale";
> -  version = "0.16.4";
> +  version = "0.17.0";

SHAs need to updating.
