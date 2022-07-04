From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppx_optcomp: 0.14.3 -> 0.15.0
Date: Mon, 04 Jul 2022 18:01:02 +0000
Message-ID: <165062.rc913182226@nixpkgs.nixlore.dev>
In-Reply-To: <165062.patch.f0a5a020dc1c@nixpkgs.nixlore.dev>
References: <165062@nixpkgs.nixlore.dev> <165062.patch.f0a5a020dc1c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165062#discussion_r913182226
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/janestreet/0.14.nix b/pkgs/development/ocaml-modules/janestreet/0.14.nix
> @@ -595,7 +595,7 @@ with self;
>  
>    ppx_sexp_conv = janePackage {
>      pname = "ppx_sexp_conv";
> -    version = "0.14.3";
> +    version = "0.15.0";

```suggestion
    version = "0.15.1";
```
https://opam.ocaml.org/packages/ppx_sexp_conv
