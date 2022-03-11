From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] treewide: fetchFromGitHub
Date: Fri, 11 Mar 2022 16:03:16 +0000
Message-ID: <163582.rc824855548@nixpkgs.nixlore.dev>
In-Reply-To: <163582.patch.8e9dcca200a1@nixpkgs.nixlore.dev>
References: <163582@nixpkgs.nixlore.dev> <163582.patch.8e9dcca200a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163582#discussion_r824855548
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gawp/default.nix b/pkgs/tools/misc/gawp/default.nix
> @@ -1,18 +1,18 @@
> -{ lib, buildGoPackage, fetchgit }:
> +{ lib, buildGoPackage, fetchFromGitHub }:
>  
>  with builtins;

```suggestion
```
Unused
