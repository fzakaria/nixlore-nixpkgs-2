From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-jira: 1.0.17 -> 1.0.23
Date: Sun, 31 May 2020 10:25:41 +0000
Message-ID: <89183.rc432932023@nixpkgs.nixlore.dev>
In-Reply-To: <89183.rc432914864@nixpkgs.nixlore.dev>
References: <89183@nixpkgs.nixlore.dev> <89183.rc432914864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89183#discussion_r432932023
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -7848,6 +7848,12 @@
> [...]
>      name = "Tim Put";
>    };
> +  timstott = {
> +    email = "stott.timothy@gmail.com";
> +    github = "timstott";
> +    githubId = 1334474;
> +    name = "Timothy Stott";
> +  };

Excellent point. I've extracted it to its own commit https://github.com/NixOS/nixpkgs/pull/89183/commits/e536b9e208955af925c8de8ddccc9f6edab0981b
