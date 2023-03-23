From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/hidpi: remove harder
Date: Thu, 23 Mar 2023 19:03:03 +0000
Message-ID: <222689.rc1146696253@nixpkgs.nixlore.dev>
In-Reply-To: <222689.patch.c9a74cf40f72@nixpkgs.nixlore.dev>
References: <222689@nixpkgs.nixlore.dev> <222689.patch.c9a74cf40f72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222689#discussion_r1146696253
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/fonts/fontconfig.nix b/nixos/modules/config/fonts/fontconfig.nix
> @@ -7,6 +7,19 @@ This module generates a package containing configuration files and link it in /e
> [...]
> +See prior art:
> +- https://github.com/NixOS/nixpkgs/pull/194594
> +- https://github.com/NixOS/nixpkgs/pull/222236
> +- https://github.com/NixOS/nixpkgs/pull/222689
> +
> +And do not repeat our mistakes.
> +
> +- @K900, March 2022

```suggestion
- @K900, March 2023
```
