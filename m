From: "pimeys" <pimeys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pscale: Init at 0.51.0
Date: Sat, 03 Jul 2021 08:39:27 +0000
Message-ID: <129005.rc663337979@nixpkgs.nixlore.dev>
In-Reply-To: <129005.rc663307751@nixpkgs.nixlore.dev>
References: <129005@nixpkgs.nixlore.dev> <129005.rc663307751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129005#discussion_r663337979
X-GitHub-Login: pimeys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/pscale/default.nix b/pkgs/development/tools/pscale/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoModule, fetchFromGitHub, ... }:

no, fixed.
