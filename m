From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.semantics: init
Date: Wed, 23 Jun 2021 06:17:07 +0000
Message-ID: <127537.rc656790388@nixpkgs.nixlore.dev>
In-Reply-To: <127537.patch.404630349f5d@nixpkgs.nixlore.dev>
References: <127537@nixpkgs.nixlore.dev> <127537.patch.404630349f5d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127537#discussion_r656790388
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/coq-modules/semantics/default.nix b/pkgs/development/coq-modules/semantics/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  release."8.13.0".sha256 = "sha256-8bDr/Ovl6s8BFaRcHeS5H33/K/pYdeKfSN+krVuKulQ=";
> +  release."8.11.1".sha256 = "sha256-jTPgcXSNn1G2mMDC7ocFcmqs8svB7Yo1emXP15iuxiU=";
> +  release."8.9.0".sha256 = "sha256-UBsvzlDEZsZsVkbUI0GbFEhpxnnLCiaqlqDyWVC5I6s=";
> +  release."8.8.0".sha256 = "sha256-k2nQyNw9KT3wY7bGy8KGILF44sLxkBYqdFpzFE9fgyw=";
> +  release."8.7.0".sha256 = "sha256-k2nQyNw9KT3wY7bGy8KGILF44sLxkBYqdFpzFE9fgyw=";
> +  release."8.6.0".sha256 = "sha256-GltkGQ3tJqUPAbdDkqqvKLLhMOap50XvGaCkjshiNdY=";
> +  release."8.5.0".sha256 = "sha256-sS+kAmC3c4YVPWsFH62AbHALVbUaSeh7DMOS5ACzfLY=";

```suggestion
```

Version 8.5.0 is more broken that the other versions (harder to patch).
