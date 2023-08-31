From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] redisinsight: init at 2.30.0
Date: Thu, 31 Aug 2023 12:20:29 +0000
Message-ID: <252557.rc1311544591@nixpkgs.nixlore.dev>
In-Reply-To: <252557.r1604626713@nixpkgs.nixlore.dev>
References: <252557@nixpkgs.nixlore.dev> <252557.r1604626713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252557#discussion_r1311544591
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6318,6 +6318,12 @@
> [...]
>      name = "Robin Gloster";
>    };
> +  gmemstr = {
> +    email = "git@gmem.ca";
> +    github = "gmemstr";
> +    githubId = 1878840;
> +    name = "Gabriel Simmer";
> +  };

This should be an individual commit.
