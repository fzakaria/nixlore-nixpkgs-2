From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosenpass: refactor, add module and test
Date: Thu, 21 Sep 2023 02:46:32 +0000
Message-ID: <254813.rc1332380328@nixpkgs.nixlore.dev>
In-Reply-To: <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
References: <254813@nixpkgs.nixlore.dev> <254813.patch.ed1399a80fc3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254813#discussion_r1332380328
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/rosenpass/tools.nix b/pkgs/tools/networking/rosenpass/tools.nix
> @@ -0,0 +1,37 @@
> [...]
> +, makeWrapper
> +, stdenv
> +, coreutils
> +, findutils
> +, gawk
> +, rosenpass
> +, wireguard-tools
> +,

```suggestion
```
