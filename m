From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] terraform-providers: remove archived providers
Date: Sun, 02 Jan 2022 11:56:32 +0000
Message-ID: <153015.rc777201085@nixpkgs.nixlore.dev>
In-Reply-To: <153015.rc777120327@nixpkgs.nixlore.dev>
References: <153015@nixpkgs.nixlore.dev> <153015.rc777120327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153015#discussion_r777201085
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/terraform-providers/default.nix b/pkgs/applications/networking/cluster/terraform-providers/default.nix
> @@ -52,14 +52,43 @@ let
> [...]
> +    profitbricks = archived; # added 2022/01
> +    pureport = archived; # added 2022/01
> +    rancher = archived; # added 2022/01
> +    rightscale = archived; # added 2022/01
> +    runscope = archived; # added 2022/01
> +    softlayer = archived; # added 2022/01
> +    telefonicaopencloud = archived; # added 2022/01
> +    terraform = archived; # added 2022/01

Ok, nevermind.
