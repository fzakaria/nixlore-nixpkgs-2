From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-leptos: init at 0.1.8
Date: Sun, 19 Mar 2023 21:13:09 +0000
Message-ID: <222083.rc1141469530@nixpkgs.nixlore.dev>
In-Reply-To: <222083.patch.e3bd0c52861f@nixpkgs.nixlore.dev>
References: <222083@nixpkgs.nixlore.dev> <222083.patch.e3bd0c52861f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222083#discussion_r1141469530
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -1845,6 +1845,11 @@
>      githubId = 75972;
>      name = "Ben Booth";
>    };
> +  benwis = {
> +    name = "Ben Wishovich";
> +    email = "ben@benw.is";
> +    github = "benwis";
> +    githubId = 6953353;

You're missing a `}`.
