From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openbugs: init at 3.2.3
Date: Tue, 23 May 2023 13:18:25 +0000
Message-ID: <233506.rc1202317422@nixpkgs.nixlore.dev>
In-Reply-To: <233506.patch.59b3572a6715@nixpkgs.nixlore.dev>
References: <233506@nixpkgs.nixlore.dev> <233506.patch.59b3572a6715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233506#discussion_r1202317422
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -917,6 +917,12 @@
> [...]
>      name = "André Silva";
>    };
> +  andresnav = {
> +    email = "nix@andresnav.com";
> +    github = "andres-nav";
> +    githubId = 118762770;
> +    name = "Andres Navarro";
> +  };

You should add yourself to the list in a separate commit with the message `maintainers: add andresnav`.
