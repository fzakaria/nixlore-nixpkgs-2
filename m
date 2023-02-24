From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_ocamlPackages.functoria:_4.2.0_=E2=86=92_4.3.4?=
Date: Fri, 24 Feb 2023 14:47:21 +0000
Message-ID: <217988.rc1117117487@nixpkgs.nixlore.dev>
In-Reply-To: <217988.patch.f7fe795ca0ec@nixpkgs.nixlore.dev>
References: <217988@nixpkgs.nixlore.dev> <217988.patch.f7fe795ca0ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217988#discussion_r1117117487
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/functoria/default.nix b/pkgs/development/ocaml-modules/functoria/default.nix
> @@ -4,13 +4,14 @@
>  
>  buildDunePackage rec {
>    pname   = "functoria";
> -  version = "4.2.0";
> +  version = "4.3.3";

```suggestion
  version = "4.3.4";
```
Just had a new release:

https://github.com/mirage/mirage/releases/tag/v4.3.4
