From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gossa: init at 0.2.2
Date: Thu, 23 Feb 2023 16:07:44 +0000
Message-ID: <217698.rc1115919505@nixpkgs.nixlore.dev>
In-Reply-To: <217698.patch.573f83e17f09@nixpkgs.nixlore.dev>
References: <217698@nixpkgs.nixlore.dev> <217698.patch.573f83e17f09@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217698#discussion_r1115919505
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4010,6 +4010,11 @@
>      githubId = 1931963;
>      name = "David Sferruzza";
>    };
> +  dsymbol = {
> +    name = "dsymbol";
> +    github = "dsymbol";
> +    githubId = 88138099;
> +  };

Adding yourself as a maintainer should be a separate commit.
