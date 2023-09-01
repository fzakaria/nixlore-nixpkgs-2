From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emilua: init at 0.4.3
Date: Fri, 01 Sep 2023 07:45:15 +0000
Message-ID: <252630.rc1312688709@nixpkgs.nixlore.dev>
In-Reply-To: <252630.patch.cf9a30d63c32@nixpkgs.nixlore.dev>
References: <252630@nixpkgs.nixlore.dev> <252630.patch.cf9a30d63c32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252630#discussion_r1312688709
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -10485,6 +10485,12 @@
> [...]
>      name = "MangoIV";
>    };
> +  manipuladordedados = {
> +    email = "manipuladordedados@gmail.com";
> +    github = "manipuladordedados";
> +    githubId = 1189862;
> +    name = "Valter Nazianzeno";
> +  };

This needs to be the first commit, and it should be separate commit. See this for inspiration https://github.com/NixOS/nixpkgs/pull/250939/commits.
