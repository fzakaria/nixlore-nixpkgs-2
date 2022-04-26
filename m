From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] feat: add support for the RaspberryPi CM4
Date: Tue, 26 Apr 2022 23:11:34 +0000
Message-ID: <170528.rc859215826@nixpkgs.nixlore.dev>
In-Reply-To: <170528.rc859207601@nixpkgs.nixlore.dev>
References: <170528@nixpkgs.nixlore.dev> <170528.rc859207601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170528#discussion_r859215826
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
> @@ -19,10 +20,10 @@
>  }:
>  
>  let
> -  defaultVersion = "2021.10";
> +  defaultVersion = "2022.01";

Because our precious patches don't work there yet.

I might try rebasing them later, but I must admit I'm running out of gas :P
