From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remontoire: init at 20220619
Date: Tue, 15 Aug 2023 19:51:25 +0000
Message-ID: <249141.rc1295044993@nixpkgs.nixlore.dev>
In-Reply-To: <249141.rc1293632703@nixpkgs.nixlore.dev>
References: <249141@nixpkgs.nixlore.dev> <249141.rc1293632703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249141#discussion_r1295044993
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/remontoire/default.nix b/pkgs/applications/misc/remontoire/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +, meson
> +, ninja
> +, pkg-config
> +, python3
> +, vala
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: rec {

done
