From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] video/cast-control: init at 0.11.4
Date: Fri, 03 Sep 2021 09:38:28 +0000
Message-ID: <136540.rc701751846@nixpkgs.nixlore.dev>
In-Reply-To: <136540.patch.188413e44f16@nixpkgs.nixlore.dev>
References: <136540@nixpkgs.nixlore.dev> <136540.patch.188413e44f16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136540#discussion_r701751846
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -271,6 +271,8 @@ in {
>  
>    aioextensions = callPackage ../development/python-modules/aioextensions { };
>  
> +  aiofile = callPackage ../development/python-modules/aiofile { };
> +

```suggestion

```
