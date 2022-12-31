From: "illdefined" <illdefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xnec2c: init at 4.4.12
Date: Sat, 31 Dec 2022 19:21:03 +0000
Message-ID: <208365.rc1059673132@nixpkgs.nixlore.dev>
In-Reply-To: <208365.rc1059527227@nixpkgs.nixlore.dev>
References: <208365@nixpkgs.nixlore.dev> <208365.rc1059527227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208365#discussion_r1059673132
X-GitHub-Login: illdefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/xnec2c/default.nix b/pkgs/applications/science/physics/xnec2c/default.nix
> @@ -0,0 +1,31 @@
> +{ lib
> +, stdenv
> +, fetchurl
> +, autoreconfHook
> +, pkg-config
> +, which
> +, gtk3
> +, openblas

Thanks!
