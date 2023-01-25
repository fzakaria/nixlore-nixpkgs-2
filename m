From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc_cli: init at 1.46.6
Date: Wed, 25 Jan 2023 10:18:12 +0000
Message-ID: <212165.rc1086448110@nixpkgs.nixlore.dev>
In-Reply-To: <212165.patch.24a60ae8fdf9@nixpkgs.nixlore.dev>
References: <212165@nixpkgs.nixlore.dev> <212165.patch.24a60ae8fdf9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212165#discussion_r1086448110
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3725,6 +3725,12 @@
>      githubId = 39825;
>      name = "Dominik Honnef";
>    };
> +  doriath = {

Please put these changes into a separate commit with the title like "maintainers: add doriath"
