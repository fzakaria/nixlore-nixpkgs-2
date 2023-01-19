From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] i2p: 1.9.0 -> 2.0.0
Date: Thu, 19 Jan 2023 17:56:27 +0000
Message-ID: <202275.rc1081627500@nixpkgs.nixlore.dev>
In-Reply-To: <202275.patch.3e0a478e83e1@nixpkgs.nixlore.dev>
References: <202275@nixpkgs.nixlore.dev> <202275.patch.3e0a478e83e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202275#discussion_r1081627500
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/feather/default.nix b/pkgs/applications/blockchains/feather/default.nix
> @@ -0,0 +1,99 @@
> +{ lib, stdenv, cmake, ccache

Please make another PR for this one, here we focus on only on i2p.
