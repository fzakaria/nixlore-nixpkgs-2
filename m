From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Mon, 22 Feb 2021 14:28:30 +0000
Message-ID: <113994.rc580291383@nixpkgs.nixlore.dev>
In-Reply-To: <113994@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#discussion_r580291383
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7203,6 +7203,12 @@
> [...]
>      name = "Piotr Bogdan";
>    };
> +  pborzenkov = {
> +    email = "pavel@borzenkov.net";
> +    github = "pborzenkov";
> +    githubId = 434254;
> +    name = "Pavel Borzenkov";
> +  };

Please add yourself as a maintainer in a separate commit with the message `maintainers: add pborzenkov`.
