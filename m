From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protoc-gen-twirp_typescript: updated to latest (last) version
Date: Sun, 25 Jun 2023 22:17:53 +0000
Message-ID: <198269.rc1241301224@nixpkgs.nixlore.dev>
In-Reply-To: <198269.patch.12cea064d182@nixpkgs.nixlore.dev>
References: <198269@nixpkgs.nixlore.dev> <198269.patch.12cea064d182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198269#discussion_r1241301224
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3372,6 +3372,12 @@
> [...]
>      name = "Dawid Gliwka";
>    };
> +  dgollings = {
> +    email = "daniel.gollings+nixpkgs@gmail.com";
> +    github = "dgollings";
> +    githubId = 2032823;
> +    name = "Daniel Gollings";
> +  };

please rename this commit to `maintainers: add dgollings`
