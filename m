From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimix-cursor-theme: init at 2020-02-24
Date: Thu, 06 Jul 2023 10:50:22 +0000
Message-ID: <241054.rc1254268376@nixpkgs.nixlore.dev>
In-Reply-To: <241054.patch.ee4d4f601361@nixpkgs.nixlore.dev>
References: <241054@nixpkgs.nixlore.dev> <241054.patch.ee4d4f601361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241054#discussion_r1254268376
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2416,6 +2416,12 @@
> [...]
>      githubId = 5932804;
>    };
> +  bryceberger = {
> +    name = "Bryce Berger";
> +    email = "bryce.z.berger@gmail.com";
> +    github = "bryceberger";
> +    githubId = 9222441;
> +  };

please split this into it's own commit :D 

called: `maintainers: add bryceberger`
