From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: sort alphabetically
Date: Sun, 29 Jan 2023 20:51:11 +0000
Message-ID: <213441.rc1090049529@nixpkgs.nixlore.dev>
In-Reply-To: <213441.patch.c60c72872b9b@nixpkgs.nixlore.dev>
References: <213441@nixpkgs.nixlore.dev> <213441.patch.c60c72872b9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213441#discussion_r1090049529
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15848,574 +16417,5 @@
> [...]
> -  srounce = {
> -    name = "Samuel Rounce";
> -    email = "me@samuelrounce.co.uk";
> -    github = "srounce";
> -    githubId = 60792;
> -  };
>  }
> +/* Keep the list alphabetically sorted. */

Are we losing a line somewhere? Both files have 16421 lines, while this one has an extra comment.
