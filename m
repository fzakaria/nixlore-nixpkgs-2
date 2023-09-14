From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linux_xanmod, linux_xanmod_latest: 2023-09-13
Date: Thu, 14 Sep 2023 08:39:44 +0000
Message-ID: <255063.rc1325591961@nixpkgs.nixlore.dev>
In-Reply-To: <255063.patch.3ab6f673fc4c@nixpkgs.nixlore.dev>
References: <255063@nixpkgs.nixlore.dev> <255063.patch.3ab6f673fc4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255063#discussion_r1325591961
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/xanmod-kernels.nix b/pkgs/os-specific/linux/kernel/xanmod-kernels.nix
> @@ -3,14 +3,14 @@
> [...]
>      variant = "lts";
>    };
>  
>    mainVariant = {
> -    version = "6.4.15";
> -    hash = "sha256-WupJJMLqgHJ7FATwNyMwAHIUl9qj0lNH7wRYRBm0CAA=";
> +    version = "6.5.3";
> +    hash = "sha256-2giaFyN3kWzQ9cl1mTM9ecSlwoQS+dm3/LvbTAHjZ/A=";

6.5 has been promoted to main 👍
