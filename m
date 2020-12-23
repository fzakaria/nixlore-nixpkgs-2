From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: add fab
Date: Wed, 23 Dec 2020 00:20:39 +0000
Message-ID: <107315.rc547569294@nixpkgs.nixlore.dev>
In-Reply-To: <107315.patch.560dc49bff94@nixpkgs.nixlore.dev>
References: <107315@nixpkgs.nixlore.dev> <107315.patch.560dc49bff94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107315#discussion_r547569294
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2905,6 +2905,16 @@
> [...]
>    };
> +  fab = {
> +    email = "mail@fabian-affolter.ch";
> +    name = "Fabian Affolter";
> +    github = "fabaff";
> +    githubId = 116184;
> +    keys = [{
> +      longkeyid = "dsa1024/0xE23CD2DD36A4397F";

That looks somewhat dated. 🤨
