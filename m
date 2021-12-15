From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] llama: init at 1.0.1
Date: Wed, 15 Dec 2021 13:41:33 +0000
Message-ID: <150472.rc769635760@nixpkgs.nixlore.dev>
In-Reply-To: <150472.rc769621003@nixpkgs.nixlore.dev>
References: <150472@nixpkgs.nixlore.dev> <150472.rc769621003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150472#discussion_r769635760
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -13402,4 +13402,16 @@
> [...]
> +    githubId = 3718120;
> +  };
> +  antonmedv = {
> +    name = "Anton Medvedev";
> +    email = "anton+github@medv.io";
> +    github = "antonmedv";
> +    githubId = 141232;
> +  };

Ah no, only the maintainer of the nix code should be added. 

A different commit is fine.
