From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages.caqti: 1.7.0 -> 1.8.0
Date: Thu, 21 Apr 2022 21:04:17 +0000
Message-ID: <169576.rc855592480@nixpkgs.nixlore.dev>
In-Reply-To: <169576.rc855439303@nixpkgs.nixlore.dev>
References: <169576@nixpkgs.nixlore.dev> <169576.rc855439303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169576#discussion_r855592480
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/alcotest/default.nix b/pkgs/development/ocaml-modules/alcotest/default.nix
> @@ -1,18 +1,20 @@
>  { lib, buildDunePackage, fetchurl
> -, astring, cmdliner, fmt, uuidm, re, stdlib-shims, uutf
> +, astring, cmdliner, fmt, uuidm, re, stdlib-shims, uutf, ocaml-syntax-shims

No problem, it wasn't too unlikely that I would have missed this 😂
