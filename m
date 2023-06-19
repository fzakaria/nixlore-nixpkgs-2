From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] semgrep{,-core}: 1.15.0 -> 1.27.0
Date: Mon, 19 Jun 2023 12:33:59 +0000
Message-ID: <235466.rc1233994331@nixpkgs.nixlore.dev>
In-Reply-To: <235466.rc1231568412@nixpkgs.nixlore.dev>
References: <235466@nixpkgs.nixlore.dev> <235466.rc1231568412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235466#discussion_r1233994331
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/semgrep/semgrep-core2.nix b/pkgs/tools/security/semgrep/semgrep-core2.nix
> @@ -0,0 +1,73 @@
> +{ lib, stdenv, fetchFromGitHub, dune_3, pcre, ocamlPackages }:

removed
