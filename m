From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] turbo: init at 1.7.0
Date: Thu, 08 Dec 2022 09:11:03 +0000
Message-ID: <200788.rc1043098679@nixpkgs.nixlore.dev>
In-Reply-To: <200788.patch.d76127f9fef3@nixpkgs.nixlore.dev>
References: <200788@nixpkgs.nixlore.dev> <200788.patch.d76127f9fef3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200788#discussion_r1043098679
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/turbo/default.nix b/pkgs/tools/misc/turbo/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    sha256 = "csapIeVB0FrLnmtUmLrRe8y54xmK50X30CV476DXEZI=";
> +  };
> +
> +  modRoot = "cli";
> +
> +  vendorSha256 = "Kx/CLFv23h2TmGe8Jwu+S3QcONfqeHk2fCW1na75c0s=";
> +
> +  nativeBuildInputs = [

buildInputs
