From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreman: 0.3.9 -> 0.3.11
Date: Fri, 18 Mar 2022 10:02:54 +0000
Message-ID: <163805.rc829854853@nixpkgs.nixlore.dev>
In-Reply-To: <163805.patch.cf13353af48f@nixpkgs.nixlore.dev>
References: <163805@nixpkgs.nixlore.dev> <163805.patch.cf13353af48f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163805#discussion_r829854853
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/goreman/default.nix b/pkgs/tools/system/goreman/default.nix
> @@ -2,14 +2,14 @@
>  
>  buildGoModule rec {
>    pname = "goreman";
> -  version = "0.3.9";
> +  version = "0.3.11";
>    rev = "df1209e7cdbad10aecc0aa75d332bc32822925f5";

```suggestion
  rev = "6006c6e410ec5a5ba22b50e96227754a42f2834d";
```
