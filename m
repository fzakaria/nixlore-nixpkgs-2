From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Python fbprophet
Date: Mon, 29 Jun 2020 17:48:13 +0000
Message-ID: <91701.rc447146248@nixpkgs.nixlore.dev>
In-Reply-To: <91701.rc446604020@nixpkgs.nixlore.dev>
References: <91701@nixpkgs.nixlore.dev> <91701.rc446604020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91701#discussion_r447146248
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8989,4 +8989,39 @@
> [...]
> +    github = "ariddell";
> +    githubId = 19950;
> +  };
> +  wolfhong = {
> +    email = "1505169+wolfhong@users.noreply.github.com";
> +    github = "wolfhong";
> +    githubId = 1505169;
> +  };

Please don't add people unless you have their explicit permission to be added to nixpkgs as a package manager.

There's a difference between being a maintainer of a python package, and being a maintainer nixpkgs package. They are often not the same person.
