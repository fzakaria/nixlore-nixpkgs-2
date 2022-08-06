From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add aws-encryption-sdk Python Package
Date: Sat, 06 Aug 2022 23:11:42 +0000
Message-ID: <178541.rc939584605@nixpkgs.nixlore.dev>
In-Reply-To: <178541.patch.f2a6c36ceed2@nixpkgs.nixlore.dev>
References: <178541@nixpkgs.nixlore.dev> <178541.patch.f2a6c36ceed2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178541#discussion_r939584605
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -12010,6 +12010,12 @@
> [...]
>      name = "Solène Rapenne";
>    };
> +  sree = {
> +    email = "sreec@canva.com";
> +    github = "pathway27";
> +    githubId = 1563316;
> +    name = "Sreekara Chelamalla";
> +  };

Please separate this change into a separate commit titled `maintainers: add sree`.
