From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] amiri: 0.900 -> 1.000
Date: Mon, 05 Dec 2022 09:47:45 +0000
Message-ID: <204614.rc1039367594@nixpkgs.nixlore.dev>
In-Reply-To: <204614.patch.7820c6aaf100@nixpkgs.nixlore.dev>
References: <204614@nixpkgs.nixlore.dev> <204614.patch.7820c6aaf100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204614#discussion_r1039367594
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/amiri/default.nix b/pkgs/data/fonts/amiri/default.nix
> @@ -1,14 +1,14 @@
> [...]
>  
>    url = "https://github.com/alif-type/amiri/releases/download/${version}/${name}.zip";
>  
> -  sha256 = "sha256-FjuzWW9xVWDOxHBwYL4pmopQVc9KYHGHhye5tPdw68s=";
> +  sha256 = "sha256-hG6m/zsGoGF5/xhHz9EHVL9Sg9dlQqfXpQ/lqNyI1vU=";
>  
>    postFetch = ''
>      rm -rf $out/otf

```suggestion
```
