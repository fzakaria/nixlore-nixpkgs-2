From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] charles: 4.2.8 -> 4.6.1
Date: Mon, 25 Jan 2021 21:35:23 +0000
Message-ID: <110815.rc564059000@nixpkgs.nixlore.dev>
In-Reply-To: <110815.patch.cd5264c66c43@nixpkgs.nixlore.dev>
References: <110815@nixpkgs.nixlore.dev> <110815.patch.cd5264c66c43@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110815#discussion_r564059000
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/charles/default.nix b/pkgs/applications/networking/charles/default.nix
> @@ -1,13 +1,15 @@
>  {
> -lib, stdenv
> +lib
> +, stdenv
>  , makeWrapper
>  , makeDesktopItem
>  , fetchurl
>  , jdk8

```suggestion
```
