From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xbar: init at 2.1.7-beta
Date: Sun, 10 Nov 2024 19:33:36 +0000
Message-ID: <209794.rc1835766503@nixpkgs.nixlore.dev>
In-Reply-To: <209794.patch.c304abf7cf0e@nixpkgs.nixlore.dev>
References: <209794@nixpkgs.nixlore.dev> <209794.patch.c304abf7cf0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209794#discussion_r1835766503
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xb/xbar/package.nix b/pkgs/by-name/xb/xbar/package.nix
> @@ -0,0 +1,39 @@
> +{
> +  lib,
> +  stdenvNoCC,
> +  fetchurl,
> +  undmg,
> +  ...

```suggestion
```
