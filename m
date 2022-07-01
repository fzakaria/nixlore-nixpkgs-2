From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go-tools: 2021.1.2 -> 2022.1.2
Date: Fri, 01 Jul 2022 20:28:40 +0000
Message-ID: <179827.rc912235007@nixpkgs.nixlore.dev>
In-Reply-To: <179827.patch.c496c3977a1c@nixpkgs.nixlore.dev>
References: <179827@nixpkgs.nixlore.dev> <179827.patch.c496c3977a1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179827#discussion_r912235007
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/go-tools/default.nix b/pkgs/development/tools/go-tools/default.nix
> @@ -5,23 +5,25 @@
> [...]
>      repo = "go-tools";
>      rev = version;
> -    sha256 = "sha256-C6ekgrc+zvm8ZLvw1uYR3ZiMLCNSUw1ANEuM4bT4C/o=";
> +    sha256 = "sha256-pfZv/GZxb7weD+JFGCOknhRCsx8g5puQfpY9lZ4v6Rs=";
>    };
>  
> -  vendorSha256 = "sha256-EjCOMdeJ0whp2pHZvm4VV2K78UNKzl98Z/cQvGhWSyY=";
> +  vendorSha256 = "sha256-9SZmLe9yrr5Dig0uGHulxnng6Or7il+/Jjq3I2inc2w=";

```suggestion
  vendorSha256 = "sha256-19uLCtKuuZoVwC4SUKvYGWi2ryqAQbcKXY1iNjIqyn8=";
```
