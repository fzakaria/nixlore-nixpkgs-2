From: "nixinator" <nixinator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] methane: init at 2.0.1
Date: Fri, 30 Apr 2021 18:27:30 +0000
Message-ID: <118377.rc624080201@nixpkgs.nixlore.dev>
In-Reply-To: <118377.rc619535835@nixpkgs.nixlore.dev>
References: <118377@nixpkgs.nixlore.dev> <118377.rc619535835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118377#discussion_r624080201
X-GitHub-Login: nixinator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/methane/default.nix b/pkgs/games/methane/default.nix
> @@ -0,0 +1,70 @@
> [...]
> +, clanlib
> +, libXrender
> +, libmikmod
> +, alsaLib
> +}:
> +
> +stdenv.mkDerivation rec {
> +  pname = "super-methane-brothers";

alreet , done! thanks @SuperSandro2000
