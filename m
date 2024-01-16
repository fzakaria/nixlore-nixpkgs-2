From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exegol: init at 4.3.1
Date: Tue, 16 Jan 2024 01:28:11 +0000
Message-ID: <259785.rc1452839682@nixpkgs.nixlore.dev>
In-Reply-To: <259785.patch.78a83b6645c7@nixpkgs.nixlore.dev>
References: <259785@nixpkgs.nixlore.dev> <259785.patch.78a83b6645c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259785#discussion_r1452839682
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -58,6 +58,12 @@
> [...]
>  */
>  {
> +  _0b11stan = {
> +    name = "Tristan Auvinet Pinaudeau";
> +    email = "tristan@tic.sh";
> +    github = "0b11stan";
> +    githubId = 27831931;
> +  };

this should be it's own commit called: `maintainers: add _0b11stan`
