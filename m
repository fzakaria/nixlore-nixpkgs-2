From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiobookshelf: init module
Date: Fri, 29 Sep 2023 10:04:47 +0000
Message-ID: <258012.rc1341164680@nixpkgs.nixlore.dev>
In-Reply-To: <258012.patch.483e3acfe68b@nixpkgs.nixlore.dev>
References: <258012@nixpkgs.nixlore.dev> <258012.patch.483e3acfe68b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258012#discussion_r1341164680
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -18582,6 +18582,12 @@
> [...]
>      name = "Wolf Honoré";
>    };
> +  wietsedv = {
> +    email = "wietsedv@proton.me";
> +    github = "wietsedv";
> +    githubId = 13139101;
> +    name = "Wietse de Vries";
> +  };

Please split this into a different commit (`maintainers: add wietsedv`).
