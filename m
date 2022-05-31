From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.tsort: 2.0.0 -> 2.1.0
Date: Tue, 31 May 2022 14:47:36 +0000
Message-ID: <165677.rc885735501@nixpkgs.nixlore.dev>
In-Reply-To: <165677.patch.ca29797e93c2@nixpkgs.nixlore.dev>
References: <165677@nixpkgs.nixlore.dev> <165677.patch.ca29797e93c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165677#discussion_r885735501
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/tsort/default.nix b/pkgs/development/ocaml-modules/tsort/default.nix
> @@ -3,12 +3,12 @@
>  buildDunePackage rec {
>    pname = "tsort";
>    useDune2 = true;

```suggestion
```
