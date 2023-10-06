From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keyd: add `extraConfig` option
Date: Fri, 06 Oct 2023 11:06:58 +0000
Message-ID: <258189.rc1348579317@nixpkgs.nixlore.dev>
In-Reply-To: <258189.r1661634516@nixpkgs.nixlore.dev>
References: <258189@nixpkgs.nixlore.dev> <258189.r1661634516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258189#discussion_r1348579317
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18761,6 +18761,11 @@
>      githubId = 1595132;
>      name = "Kranium Gikos Mendoza";
>    };
> +  woojiq = {
> +    github = "woojiq";
> +    githubId = 122799969;
> +    name = "Woojiq";
> +  };

This should be added in it's own commit, as the first commit in this PR, with the summary `maintainers: add <handle>`
