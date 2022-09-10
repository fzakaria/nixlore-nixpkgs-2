From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] octosql: init at 0.9.3
Date: Sat, 10 Sep 2022 18:49:05 +0000
Message-ID: <190467.rc967689484@nixpkgs.nixlore.dev>
In-Reply-To: <190467.patch.d4fd52acde1e@nixpkgs.nixlore.dev>
References: <190467@nixpkgs.nixlore.dev> <190467.patch.d4fd52acde1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190467#discussion_r967689484
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/octosql/default.nix b/pkgs/tools/misc/octosql/default.nix
> @@ -0,0 +1,33 @@
> +{ lib
> +, buildGoModule
> +, fetchFromGitHub
> +}:
> +
> +with lib;
> +

```suggestion
```
