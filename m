From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hwdata: 0.360 -> 0.363
Date: Wed, 09 Nov 2022 11:56:49 +0000
Message-ID: <197538.rc1017841616@nixpkgs.nixlore.dev>
In-Reply-To: <197538.patch.657dd4e8bf46@nixpkgs.nixlore.dev>
References: <197538@nixpkgs.nixlore.dev> <197538.patch.657dd4e8bf46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197538#discussion_r1017841616
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/hwdata/default.nix b/pkgs/os-specific/linux/hwdata/default.nix
> @@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
>    doCheck = false; # this does build machine-specific checks (e.g. enumerates PCI bus)
>  
>    outputHashMode = "recursive";
> -  outputHash = "sha256-gkgnHy1XwP87qpQiAm31AIAkxgGm5JYxMBr60kvd+gE=";
> +  outputHash = "sha256-AvRjzRometVHJL0HV8FEasTkAFMmHPjT+rcW3mO//Yg=";

```suggestion
```
