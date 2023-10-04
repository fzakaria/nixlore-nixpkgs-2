From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Wed, 04 Oct 2023 14:55:37 +0000
Message-ID: <250792.rc1345950198@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1343701365@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1343701365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1345950198
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/rkvm.nix b/nixos/modules/services/misc/rkvm.nix
> @@ -0,0 +1,168 @@
> [...]
> +                  Make sure this matches your client's config.
> +                '';
> +              };
> +            };
> +          };
> +
> +        default = { };
> +        description = mdDoc "Structured server dameon configuration";

I'll just quickly reopen this in case you forgot

edit: If I can figure out how to reopen it at least...
