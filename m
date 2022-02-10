From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: rename name to pname&version
Date: Thu, 10 Feb 2022 00:06:09 +0000
Message-ID: <158454.rc803193017@nixpkgs.nixlore.dev>
In-Reply-To: <158454.patch.ca1638cbff99@nixpkgs.nixlore.dev>
References: <158454@nixpkgs.nixlore.dev> <158454.patch.ca1638cbff99@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158454#discussion_r803193017
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/benchmark/default.nix b/pkgs/development/ocaml-modules/benchmark/default.nix
> @@ -1,9 +1,9 @@
>  { stdenv, lib, fetchzip, ocaml, findlib, ocamlbuild, ocaml_pcre }:
>  
> -let version = "1.4"; in

```suggestion
```
