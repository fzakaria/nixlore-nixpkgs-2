From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.lustre-v6: 6.107.3 -> 6.107.4
Date: Thu, 21 Sep 2023 07:50:22 +0000
Message-ID: <256397.rc1332628920@nixpkgs.nixlore.dev>
In-Reply-To: <256397.patch.bc45be0d4d04@nixpkgs.nixlore.dev>
References: <256397@nixpkgs.nixlore.dev> <256397.patch.bc45be0d4d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256397#discussion_r1332628920
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/lustre-v6/default.nix b/pkgs/development/ocaml-modules/lustre-v6/default.nix
> @@ -2,14 +2,14 @@
>  
>  buildDunePackage rec {
>    pname = "lustre-v6";
> -  version = "6.107.3";
> +  version = "6.107.4";
>  
>    minimalOCamlVersion = "4.12";
>    duneVersion = "3";

```suggestion
```

Looks good otherwise.
