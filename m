From: "leona-ya" <leona-ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] localproxy: init at 3.1.0
Date: Wed, 26 Jul 2023 12:48:46 +0000
Message-ID: <245073.rc1274908901@nixpkgs.nixlore.dev>
In-Reply-To: <245073.rc1273709632@nixpkgs.nixlore.dev>
References: <245073@nixpkgs.nixlore.dev> <245073.rc1273709632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245073#discussion_r1274908901
X-GitHub-Login: leona-ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15560,6 +15560,10 @@
>      githubId = 7669898;
>      name = "Katharina Fey";
>    };
> +  spalf = {
> +    email = "tom@tombarrett.xyz";
> +    name = "tom barrett";

`githubId` and `github` is helpful as then you'll be automatically requested as a reviewer in github, when someone does a PR on one of your packages
