From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 4d-minesweeper: init at 2.0
Date: Mon, 17 Jul 2023 21:33:39 +0000
Message-ID: <244054.rc1265924947@nixpkgs.nixlore.dev>
In-Reply-To: <244054.patch.c575b378c9ee@nixpkgs.nixlore.dev>
References: <244054@nixpkgs.nixlore.dev> <244054.patch.c575b378c9ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244054#discussion_r1265924947
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10651,6 +10651,12 @@
> [...]
>      githubId = 4850908;
>    };
> +  merspieler = {
> +    email = "merspieler@airmail.cc";
> +    name = "merspieler";
> +    github = "merspieler";
> +    githubId = 29063255;
> +  };

this should be it's own commit called: `maintainers: add merspieler`
