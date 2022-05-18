From: "ofek" <ofek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.hatchling: 0.25.0 -> 1.0.0
Date: Wed, 18 May 2022 14:32:47 +0000
Message-ID: <173450.rc875976100@nixpkgs.nixlore.dev>
In-Reply-To: <173450.patch.a52d1f8d56e5@nixpkgs.nixlore.dev>
References: <173450@nixpkgs.nixlore.dev> <173450.patch.a52d1f8d56e5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173450#discussion_r875976100
X-GitHub-Login: ofek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hatchling/default.nix b/pkgs/development/python-modules/hatchling/default.nix
> @@ -9,27 +9,27 @@
> [...]
> +, tomli # < 3.11
> 
>  # tests
>  , build
>  , python
>  , requests
> -, toml
> +, tomli

```suggestion
```
