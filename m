From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kuro: init at 9.0.0
Date: Mon, 06 Feb 2023 10:58:18 +0000
Message-ID: <211022.rc1097230706@nixpkgs.nixlore.dev>
In-Reply-To: <211022@nixpkgs.nixlore.dev>
References: <211022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211022#discussion_r1097230706
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2450,6 +2450,12 @@
> [...]
>      name = "Florian Friesdorf";
>    };
> +  ChaosAttractor = {
> +    email = "lostattractor@gmail.com";
> +    github = "LostAttractor";
> +    githubId = 46527539;
> +    name = "ChaosAttractor";
> +  };

Don't need this right now, and you should squash the commits into one: `kuro: init at 8.1.8`
