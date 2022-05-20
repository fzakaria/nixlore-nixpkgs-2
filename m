From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] karate: init at 1.2.0
Date: Fri, 20 May 2022 16:03:48 +0000
Message-ID: <158007.rc878308433@nixpkgs.nixlore.dev>
In-Reply-To: <158007.patch.8419c3d260ab@nixpkgs.nixlore.dev>
References: <158007@nixpkgs.nixlore.dev> <158007.patch.8419c3d260ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158007#discussion_r878308433
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6570,6 +6570,12 @@
> [...]
>      name = "James Kent";
>    };
> +  kephasp = {
> +    email = "pierre@nothos.net";
> +    github = "kephas";
> +    githubId = 762421;
> +    name = "Pierre Thierry";
> +  };

This needs to be in its own commit. See contributing
