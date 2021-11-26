From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_nix-plugins:_6.0.0_=E2=86=92_8.0.0.?=
Date: Fri, 26 Nov 2021 12:29:09 +0000
Message-ID: <147484.rc757462427@nixpkgs.nixlore.dev>
In-Reply-To: <147484.patch.c2f37f240c02@nixpkgs.nixlore.dev>
References: <147484@nixpkgs.nixlore.dev> <147484.patch.c2f37f240c02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147484#discussion_r757462427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/nix-plugins/default.nix b/pkgs/development/libraries/nix-plugins/default.nix
> @@ -2,13 +2,13 @@
> [...]
>      owner = "shlevy";
>      repo = "nix-plugins";
>      rev = version;
> -    sha256 = "08kxdci0sijj1hfkn3dbr7nbpb9xck0xr3xa3a0j116n4kvwb6qv";
> +    hash = "sha256-Zz8cPHK4w0qimYu6III6XfiKVQIzEMMV9P6ER5fveZY=";
>    };
>  
>    nativeBuildInputs = [ cmake pkg-config ];

Maybe you want to add yourself as a maintainer of the package.
