From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cod: init at unstable-2020-09-10
Date: Fri, 11 Sep 2020 20:34:40 +0000
Message-ID: <97700.rc487277630@nixpkgs.nixlore.dev>
In-Reply-To: <97700.rc487122395@nixpkgs.nixlore.dev>
References: <97700@nixpkgs.nixlore.dev> <97700.rc487122395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97700#discussion_r487277630
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/cod/default.nix b/pkgs/tools/misc/cod/default.nix
> @@ -0,0 +1,24 @@
> +{ lib, fetchFromGitHub, buildGoPackage }:
> +
> +buildGoPackage rec {

it is this already.
