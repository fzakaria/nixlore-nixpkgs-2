From: "Tungsten842" <Tungsten842@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxKernels.kernels.linux_xanmod: 5.15.40 -> 5.15.43
Date: Fri, 03 Jun 2022 16:24:13 +0000
Message-ID: <175917.rc889128364@nixpkgs.nixlore.dev>
In-Reply-To: <175917.patch.58b3f6693151@nixpkgs.nixlore.dev>
References: <175917@nixpkgs.nixlore.dev> <175917.patch.58b3f6693151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175917#discussion_r889128364
X-GitHub-Login: Tungsten842
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -2,9 +2,9 @@
> [...]
> -    version = "5.15.40";
> +    version = "5.15.43";
>      suffix = "xanmod1";
> -    hash = "sha256-P9pRPfzBVQNhWp6ulDiBgV/ki2C0CTbIRV6KRhUD+vQ=";
> +    hash = "sha256-MeH9RUPDiuN22eAZ18v+N3aIT18dQ3FnTkcQV0MjB4k=";
>    };
>  
>    edgeVariant = {

Can you also update the edgeVariant?
