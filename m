From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] souffle: 2.0.2 -> 2.2
Date: Wed, 23 Mar 2022 03:10:46 +0000
Message-ID: <164103.rc832808035@nixpkgs.nixlore.dev>
In-Reply-To: <164103.patch.1c87ec555a9b@nixpkgs.nixlore.dev>
References: <164103@nixpkgs.nixlore.dev> <164103.patch.1c87ec555a9b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164103#discussion_r832808035
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/souffle/default.nix b/pkgs/development/compilers/souffle/default.nix
> @@ -1,6 +1,6 @@
>  { lib, stdenv, fetchFromGitHub, fetchpatch

```suggestion
{ lib, stdenv, fetchFromGitHub
```
