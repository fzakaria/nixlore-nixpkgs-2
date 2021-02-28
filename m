From: "akshatagarwl" <akshatagarwl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pleroma-bot: init at 0.8.6
Date: Sun, 28 Feb 2021 15:37:12 +0000
Message-ID: <114670.rc584315402@nixpkgs.nixlore.dev>
In-Reply-To: <114670.patch.d4cced08b90f@nixpkgs.nixlore.dev>
References: <114670@nixpkgs.nixlore.dev> <114670.patch.d4cced08b90f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114670#discussion_r584315402
X-GitHub-Login: akshatagarwl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -8039,6 +8039,12 @@
> [...]
>      name = "Roberto Di Remigio";
>    };
> +  robertoszek = {
> +    email = "robertoszek@robertoszek.xyz";
> +    github = "robertoszek";
> +    githubId = 1080963;
> +    name = "Roberto";
> +  };

Can you split this in a different commit with the message `maintainers: add robertoszek`?
