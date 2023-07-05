From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] PHP extension scrypt: init at 2.0.1
Date: Wed, 05 Jul 2023 13:12:22 +0000
Message-ID: <241689.rc1253090526@nixpkgs.nixlore.dev>
In-Reply-To: <241689.patch.990062b68b0e@nixpkgs.nixlore.dev>
References: <241689@nixpkgs.nixlore.dev> <241689.patch.990062b68b0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241689#discussion_r1253090526
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15833,6 +15833,12 @@
> [...]
>      name = "Attila Sztupak";
>    };
> +  szucsitg = {
> +    name = "Adam Szucs-Matyas";
> +    email = "szucsitg@gmail.com";
> +    github = "szucsitg";
> +    githubId = 32290917;
> +  };

This change should be in a separate commit with a message like `maintainers: add szucsitg`
