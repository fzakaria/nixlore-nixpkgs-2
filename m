From: "antonmosich" <antonmosich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hostmux: init at 1.4.0
Date: Sat, 05 Aug 2023 12:43:30 +0000
Message-ID: <247328.rc1285046881@nixpkgs.nixlore.dev>
In-Reply-To: <247328.patch.21a524d45a55@nixpkgs.nixlore.dev>
References: <247328@nixpkgs.nixlore.dev> <247328.patch.21a524d45a55@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247328#discussion_r1285046881
X-GitHub-Login: antonmosich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5488,6 +5488,13 @@
>        }
>      ];
>    };
> +  fernsehmuell = {
> +    email = "fernsehmuel@googlemail.com";
> +    matrix = "@fernsehmuell:matrix.org";
> +    github = "fernsehmuell";
> +    githubId = "5198058";

Your `githubId` should not be in quotes
