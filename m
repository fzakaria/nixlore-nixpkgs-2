From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bilibili: init at 1.9.2-1
Date: Wed, 05 Apr 2023 12:49:37 +0000
Message-ID: <224794.rc1158475183@nixpkgs.nixlore.dev>
In-Reply-To: <224794.patch.2ce47167bc26@nixpkgs.nixlore.dev>
References: <224794@nixpkgs.nixlore.dev> <224794.patch.2ce47167bc26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224794#discussion_r1158475183
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -6985,6 +6985,12 @@
> [...]
>      name = "Jean-Charles Quillet";
>    };
> +  jedsek = {
> +    email = "jedsek@qq.com";
> +    github = "jedsek";
> +    githubId = 63626406;
> +    name = "Jedsek";
> +  };

This should be moved to a separate commit before `bilibili: init at 1.9.2-1`.
