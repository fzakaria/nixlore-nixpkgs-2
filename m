From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clipqr: init at 1.0.0
Date: Thu, 21 Jul 2022 22:09:03 +0000
Message-ID: <182222.rc927140389@nixpkgs.nixlore.dev>
In-Reply-To: <182222.patch.85518f0ef0c2@nixpkgs.nixlore.dev>
References: <182222@nixpkgs.nixlore.dev> <182222.patch.85518f0ef0c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182222#discussion_r927140389
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -14720,4 +14720,13 @@
> [...]
> +    email = "matthieu@imatt.ch";
> +    name = "Matthieu Barthel";
> +    github = "MatthieuBarthel";
> +    githubId = 435534;
> +    keys = [{
> +      fingerprint = "80EB 0F2B 484A BB80 7BEF  4145 BA23 F10E AADC 2E26";
> +    }];
> +  };

The entries should be sorted. Please move yours in an appropriate place.
