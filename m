From: "hraban" <hraban@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Sun, 25 Feb 2024 22:46:05 +0000
Message-ID: <209794.rc1501914462@nixpkgs.nixlore.dev>
In-Reply-To: <209794.patch.d65d45c669bd@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev> <209794.patch.d65d45c669bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#discussion_r1501914462
X-GitHub-Login: hraban
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -15755,6 +15755,15 @@
> [...]
> +    email = "hi@rin.rocks";
> +    github = "r17x";
> +    githubId = 16365952;
> +    name = "Rin";
> +    keys = [{
> +      fingerprint = "476A F55D 6378 F878 0709  848A 18F9 F516 1CC0 576C";
> +    }];
> +  };

I think this is supposed to go in a separate PR? Or is that old information I have?
