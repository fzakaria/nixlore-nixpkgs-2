From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qt3: remove
Date: Mon, 08 Feb 2021 10:39:39 +0000
Message-ID: <112068.rc571941969@nixpkgs.nixlore.dev>
In-Reply-To: <112068.patch.1cdf4d2d19d7@nixpkgs.nixlore.dev>
References: <112068@nixpkgs.nixlore.dev> <112068.patch.1cdf4d2d19d7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112068#discussion_r571941969
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4155,8 +4155,6 @@ in
>  
>    lp_solve = callPackage ../applications/science/math/lp_solve { };
>  
> -  lprof = callPackage ../tools/graphics/lprof { };

Can we add aliases for the removal?
