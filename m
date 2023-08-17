From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sokol: unstable-2022-06-13 -> unstable-2023-08-04
Date: Thu, 17 Aug 2023 00:34:19 +0000
Message-ID: <249610.rc1296559746@nixpkgs.nixlore.dev>
In-Reply-To: <249610.patch.3a9295f8d132@nixpkgs.nixlore.dev>
References: <249610@nixpkgs.nixlore.dev> <249610.patch.3a9295f8d132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249610#discussion_r1296559746
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/sokol/default.nix b/pkgs/development/libraries/sokol/default.nix
> @@ -2,13 +2,14 @@
> [...]
> -  version = "unstable-2022-06-13";
> +  version = "unstable-2023-08-04";
>  
>    src = fetchFromGitHub {
>      owner = "floooh";
>      repo = "sokol";
>      rev = "3c7016105f3b7463f0cfc74df8a55642e5448c11";
>      sha256 = "sha256-dKHb6GTp5aJPuWWXI4ZYnhgdXs23gGWyPymGPGwxcLY=";

rev and hash are not updated.
