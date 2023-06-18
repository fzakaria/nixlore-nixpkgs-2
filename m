From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] natural-pong: init at 0.1.0
Date: Sun, 18 Jun 2023 14:18:13 +0000
Message-ID: <234019.rc1233314240@nixpkgs.nixlore.dev>
In-Reply-To: <234019.patch.28a05a63639b@nixpkgs.nixlore.dev>
References: <234019@nixpkgs.nixlore.dev> <234019.patch.28a05a63639b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234019#discussion_r1233314240
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11192,6 +11192,12 @@
> [...]
>      name = "Sage Raflik";
>    };
> +  neosam = {
> +    email = "simon.goller@posteo.de";
> +    github = "neosam";
> +    githubId = 22085;
> +    name = "Simon Goller";
> +  };

please make this it's own commit called `maintainers: add neosam`
