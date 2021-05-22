From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] Make named fenics lib
Date: Sat, 22 May 2021 15:16:56 +0000
Message-ID: <112262.rc637415723@nixpkgs.nixlore.dev>
In-Reply-To: <112262.patch.45492aeaf1cf@nixpkgs.nixlore.dev>
References: <112262@nixpkgs.nixlore.dev> <112262.patch.45492aeaf1cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112262#discussion_r637415723
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dolfin/default.nix b/pkgs/development/libraries/dolfin/default.nix
> @@ -0,0 +1,110 @@
> +{ stdenv
> +, lib
> +, fetchFromBitbucket
> +, fetchpatch
> +# - Python Dependencies
> +, python3Packages
> +# , numpy, sympy, six, sphinx, ufl, ply, dijitso, fiat

```suggestion
```
