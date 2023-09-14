From: "0xbe7a" <0xbe7a@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pferd: 3.4.3 -> 3.5.0
Date: Thu, 14 Sep 2023 10:13:53 +0000
Message-ID: <255034.rc1325727941@nixpkgs.nixlore.dev>
In-Reply-To: <255034.rc1325190699@nixpkgs.nixlore.dev>
References: <255034@nixpkgs.nixlore.dev> <255034.rc1325190699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255034#discussion_r1325727941
X-GitHub-Login: 0xbe7a
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pferd/default.nix b/pkgs/tools/misc/pferd/default.nix
> @@ -5,14 +5,14 @@
> [...]
> -  version = "3.4.3";
> +  version = "3.5.0";
>    format = "pyproject";
>  
>    src = fetchFromGitHub {
>      owner = "Garmelon";
>      repo = "PFERD";
> -    rev = "refs/tags/v${version}";

my bad, lost in rebase
