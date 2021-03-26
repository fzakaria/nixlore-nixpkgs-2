From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperlike-go: unstable-2021-03-22 -> unstable-2021-03-26
Date: Fri, 26 Mar 2021 13:28:13 +0000
Message-ID: <117688.rc602293006@nixpkgs.nixlore.dev>
In-Reply-To: <117688.patch.ee1d429e8243@nixpkgs.nixlore.dev>
References: <117688@nixpkgs.nixlore.dev> <117688.patch.ee1d429e8243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117688#discussion_r602293006
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/paperlike-go/default.nix b/pkgs/tools/misc/paperlike-go/default.nix
> @@ -5,7 +5,7 @@
>  
>  buildGoModule {
>    pname = "paperlike-go";
> -  version = "unstable-2021-03-22";
> +  version = "unstable-2021-03-26";
>  
>    src = fetchFromGitHub {
>      owner = "leoluk";

You forgot to update the rev and hash.
