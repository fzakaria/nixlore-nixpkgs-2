From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] minetestWithPackages,minetestPackages: init (minetest bundled with mods and games, package set generated from ContentDB)
Date: Fri, 07 Oct 2022 00:57:24 +0000
Message-ID: <194749.rc989586770@nixpkgs.nixlore.dev>
In-Reply-To: <194749.rc988995294@nixpkgs.nixlore.dev>
References: <194749@nixpkgs.nixlore.dev> <194749.rc988995294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194749#discussion_r989586770
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/CODEOWNERS b/.github/CODEOWNERS
> @@ -288,3 +288,8 @@
>  # Dotnet
>  /pkgs/build-support/dotnet          @IvarWithoutBones
>  /pkgs/development/compilers/dotnet  @IvarWithoutBones
> +
> +# Minetest
> +# TODO I don't have commit access though... should I just remove this?
> +/pkgs/games/minetest                                       @fgaz
> +/maintainers/scripts/update-minetest-packages.tcl          @fgaz

Wait... @fgaz doesn't have commit access? This needs to be fixed.
