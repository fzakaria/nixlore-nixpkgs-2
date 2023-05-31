From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antidote: init at 1.8.6
Date: Wed, 31 May 2023 20:55:31 +0000
Message-ID: <234462.rc1212302111@nixpkgs.nixlore.dev>
In-Reply-To: <234462.patch.ae9d6a042986@nixpkgs.nixlore.dev>
References: <234462@nixpkgs.nixlore.dev> <234462.patch.ae9d6a042986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234462#discussion_r1212302111
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6348,13 +6348,15 @@
> [...]
>    hirenashah = {
>      email = "hiren@hiren.io";
>      github = "hirenashah";
>      githubId = 19825977;
>      name = "Hiren Shah";
>    };
>  
> +

This is unrelated changes and needs to be removed, or at least make it consistent with others.
