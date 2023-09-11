From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] [Backport release-23.05] Linux kernel updates 2023-09-06
Date: Mon, 11 Sep 2023 01:37:19 +0000
Message-ID: <254360.rc1320914110@nixpkgs.nixlore.dev>
In-Reply-To: <254360.rc1320794789@nixpkgs.nixlore.dev>
References: <254360@nixpkgs.nixlore.dev> <254360.rc1320794789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254360#discussion_r1320914110
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/linux-6.5.nix b/pkgs/os-specific/linux/kernel/linux-6.5.nix
> @@ -3,7 +3,7 @@
>  with lib;
>  
>  buildLinux (args // rec {
> -  version = "6.5.1";
> +  version = "6.5.2";

Done.
