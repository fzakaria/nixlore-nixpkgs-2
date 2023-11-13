From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] viber: 16.1.0.37 -> 21.0.0.1
Date: Mon, 13 Nov 2023 17:06:39 +0000
Message-ID: <260580.rc1391414312@nixpkgs.nixlore.dev>
In-Reply-To: <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
References: <260580@nixpkgs.nixlore.dev> <260580.patch.5fcb710206d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260580#discussion_r1391414312
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ts/tslib/package.nix b/pkgs/by-name/ts/tslib/package.nix
> @@ -0,0 +1,26 @@
> +{ lib, fetchFromGitHub, stdenv, cmake }:
> +
> +stdenv.mkDerivation rec {
> +

```suggestion
```
