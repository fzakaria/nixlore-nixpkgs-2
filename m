From: "cburstedde" <cburstedde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] p4est, p4est-sc: init at current prev3-develop tip
Date: Sat, 26 Jun 2021 15:11:53 +0000
Message-ID: <128015.rc659178944@nixpkgs.nixlore.dev>
In-Reply-To: <128015.rc658228887@nixpkgs.nixlore.dev>
References: <128015@nixpkgs.nixlore.dev> <128015.rc658228887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128015#discussion_r659178944
X-GitHub-Login: cburstedde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/p4est/default.nix b/pkgs/development/libraries/p4est/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    which
> +    gnum4
> +    autoconf
> +    automake
> +    libtool
> +    pkgconf

Done.
