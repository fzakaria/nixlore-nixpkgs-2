From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] sage: 8.9 -> 9.2
Date: Tue, 01 Dec 2020 21:55:21 +0000
Message-ID: <105615.rc533746804@nixpkgs.nixlore.dev>
In-Reply-To: <105615.patch.8100c5a44b20@nixpkgs.nixlore.dev>
References: <105615@nixpkgs.nixlore.dev> <105615.patch.8100c5a44b20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105615#discussion_r533746804
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/sage/sage-with-env.nix b/pkgs/applications/science/math/sage/sage-with-env.nix
> @@ -13,7 +13,7 @@
>  , pari
>  , gmp
>  , gfan
> -, python2
> +, python

```suggestion
, python3
```
