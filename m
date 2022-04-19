From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libdvbcsa: add package
Date: Tue, 19 Apr 2022 14:27:44 +0000
Message-ID: <168617.rc853144354@nixpkgs.nixlore.dev>
In-Reply-To: <168617.patch.4d5ce1c2b6fc@nixpkgs.nixlore.dev>
References: <168617@nixpkgs.nixlore.dev> <168617.patch.4d5ce1c2b6fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168617#discussion_r853144354
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14348,4 +14348,10 @@
> [...]
>      githubId = 10705175;
>    };
> +  melias122 = {
> +    name = "Martin Elias";
> +    email = "martin+nixpkgs@elias.sx";
> +    github = "melias122";
> +    githubId = 1027766;
> +  };

This needs to be a separate commit `maintainers: add melias122`.
