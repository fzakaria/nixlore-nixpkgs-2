From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] geogebra: 5-0-745-0 -> 5-0-783-0, geogebra6: 6-0-745-0 -> 6-0-783-0
Date: Tue, 27 Jun 2023 18:30:07 +0000
Message-ID: <238994.rc1244182814@nixpkgs.nixlore.dev>
In-Reply-To: <238994.patch.46f3360e1a75@nixpkgs.nixlore.dev>
References: <238994@nixpkgs.nixlore.dev> <238994.patch.46f3360e1a75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238994#discussion_r1244182814
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/geogebra6.nix b/pkgs/applications/science/math/geogebra/geogebra6.nix
> @@ -1,7 +1,7 @@
>  { lib, stdenv, unzip, fetchurl, electron, makeWrapper, geogebra }:
>  let
>    pname = "geogebra";
> -  version = "6-0-745-0";
> +  version = "6-0-783-0";

```suggestion
  version = "6-0-785-0";
```
