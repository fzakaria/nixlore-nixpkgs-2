From: "Infinidoge" <Infinidoge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nitter: unstable-2023-04-21 -> unstable-2023-05-19
Date: Mon, 29 May 2023 14:10:01 +0000
Message-ID: <234673.rc1209352021@nixpkgs.nixlore.dev>
In-Reply-To: <234673.rc1209030372@nixpkgs.nixlore.dev>
References: <234673@nixpkgs.nixlore.dev> <234673.rc1209030372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234673#discussion_r1209352021
X-GitHub-Login: Infinidoge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/nitter/default.nix b/pkgs/servers/nitter/default.nix
> @@ -7,13 +7,13 @@
>  
>  nimPackages.buildNimPackage rec {
>    pname = "nitter";
> -  version = "unstable-2023-04-21";
> +  version = "unstable-2023-05-19";

![image](https://github.com/NixOS/nixpkgs/assets/22727114/1bf26183-f4c8-4a3e-852f-abed729e82ae)
Seems to be timezone dependent.
