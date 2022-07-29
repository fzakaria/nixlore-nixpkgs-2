From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] purple-signald: init at 0.11.0
Date: Fri, 29 Jul 2022 17:51:24 +0000
Message-ID: <183590.rc933496535@nixpkgs.nixlore.dev>
In-Reply-To: <183590.patch.d4e80af0ff6e@nixpkgs.nixlore.dev>
References: <183590@nixpkgs.nixlore.dev> <183590.patch.d4e80af0ff6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183590#discussion_r933496535
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5312,12 +5297,33 @@
> [...]
>      name = "Hugo Tavares Reis";
>    };
> +  hufman = {
> +    email = "hufman@gmail.com";
> +    github = "hufman";
> +    githubId = 1592375;
> +    name = "Walter Huf";
> +  };

Apologies, I thought this wasn't sorted. Please don't make changes to locations of other attributes as it creates big diffs that are hard to read. You can revert changes to your previous iteration.
