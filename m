From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/autosuspend: init at version 4.3.0
Date: Thu, 19 Jan 2023 15:58:12 +0000
Message-ID: <210666.rc1081479404@nixpkgs.nixlore.dev>
In-Reply-To: <210666.patch.9c03a78c988d@nixpkgs.nixlore.dev>
References: <210666@nixpkgs.nixlore.dev> <210666.patch.9c03a78c988d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210666#discussion_r1081479404
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15367,6 +15367,12 @@
> [...]
>      name = "Quentin Vaucher";
>    };
> +  xlambein = {
> +    email = "xlambein@gmail.com";
> +    github = "xlambein";
> +    githubId = 5629059;
> +    name = "Xavier Lambein";
> +  };

please move this to a separate commit `maintainers: add xlambein`
