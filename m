From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ja2-stracciatella: 0.17.0 -> 0.19.1
Date: Thu, 29 Jun 2023 16:21:03 +0000
Message-ID: <189074.rc1246864033@nixpkgs.nixlore.dev>
In-Reply-To: <189074.patch.05c16704ee76@nixpkgs.nixlore.dev>
References: <189074@nixpkgs.nixlore.dev> <189074.patch.05c16704ee76@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189074#discussion_r1246864033
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -11290,6 +11290,16 @@
> [...]
> +    matrix = "@romatthe:matrix.org";
> +    github = "romatthe";
> +    githubId = 8373222;
> +    name = "Robin Mattheussen";
> +    keys = [{
> +      fingerprint = "F091 CD76 1D44 A8B5 5AF4  26F2 8DC3 890E 89ED E9DF";
> +    }];
> +  };

Please make this it's own commit.
