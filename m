From: "alexbakker" <alexbakker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firecracker: 1.0.0 -> 1.1.1
Date: Wed, 27 Jul 2022 16:11:48 +0000
Message-ID: <174656.rc931253264@nixpkgs.nixlore.dev>
In-Reply-To: <174656.rc931252024@nixpkgs.nixlore.dev>
References: <174656@nixpkgs.nixlore.dev> <174656.rc931252024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174656#discussion_r931253264
X-GitHub-Login: alexbakker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/firecracker/default.nix b/pkgs/applications/virtualization/firecracker/default.nix
> @@ -22,7 +22,7 @@ stdenv.mkDerivation {
>  
>    sourceRoot = ".";
>    src = dlbin {
> -    x86_64-linux = "sha256-yeWVsrvH3yYlS2uH/TkSleHjXvIDnHWcZSvLgV+CGF0=";
> +    x86_64-linux = "sha256-C7BRhjRgDoaDCRPDtUoMzovtlcl+O4jNbZyfxh7hQBY=";
>      aarch64-linux = "sha256-9ggRmijwXE9adVFv5XommgvdpeeWnWUFES+Ep2GrBVo=";

Totally missed that.
