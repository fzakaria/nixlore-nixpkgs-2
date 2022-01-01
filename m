From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: remove archived providers
Date: Sat, 01 Jan 2022 16:20:28 +0000
Message-ID: <153015.rc777120263@nixpkgs.nixlore.dev>
In-Reply-To: <153015.patch.e88350a2e5f7@nixpkgs.nixlore.dev>
References: <153015@nixpkgs.nixlore.dev> <153015.patch.e88350a2e5f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153015#discussion_r777120263
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -52,14 +52,43 @@ let
> [...]
> +    chef = archived; # added 2022/01
> +    cherryservers = archived; # added 2022/01
> +    clc = archived; # added 2022/01
> +    cobbler = archived; # added 2022/01
> +    cohesity = archived; # added 2022/01
> +    genymotion = archived; # added 2022/01
> +    hedvig = archived; # added 2022/01
> +    ignition = archived; # added 2022/01

https://github.com/community-terraform-providers/terraform-provider-ignition
