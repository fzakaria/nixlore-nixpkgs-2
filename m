From: "ethinx" <ethinx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.libtmux: fix disabledTestPaths in darwin
Date: Thu, 16 Mar 2023 16:16:42 +0000
Message-ID: <221506.rc1138985748@nixpkgs.nixlore.dev>
In-Reply-To: <221506.rc1138952830@nixpkgs.nixlore.dev>
References: <221506@nixpkgs.nixlore.dev> <221506.rc1138952830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221506#discussion_r1138985748
X-GitHub-Login: ethinx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -16946,5 +16946,11 @@
> [...]
>      name = "Diego Zamboni";
>    };
> +  ethinx = {
> +    email = "eth2net@gmail.com";
> +    github = "ethinx";
> +    githubId = 965612;
> +    name = "York Wong";
> +  };

now it should be at the right position, thanks @wegank
