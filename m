From: "lewalkingdad" <lewalkingdad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains.idea-ultimate - aarch64-linux
Date: Wed, 29 Mar 2023 01:03:18 +0000
Message-ID: <222947.rc1151293054@nixpkgs.nixlore.dev>
In-Reply-To: <222947.rc1150629793@nixpkgs.nixlore.dev>
References: <222947@nixpkgs.nixlore.dev> <222947.rc1150629793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222947#discussion_r1151293054
X-GitHub-Login: lewalkingdad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/jetbrains-jdk/jcef.nix b/pkgs/development/compilers/jetbrains-jdk/jcef.nix
> @@ -11,7 +11,7 @@
>  , lib
>  , ant
>  , ninja
> -
> +, clang

Nope, I will delete it. Good catch again :)
