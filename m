From: "tuxinaut" <tuxinaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lychee: 0.5.0 -> 0.7.0
Date: Tue, 20 Apr 2021 20:46:08 +0000
Message-ID: <119902.rc617020363@nixpkgs.nixlore.dev>
In-Reply-To: <119902.rc616868760@nixpkgs.nixlore.dev>
References: <119902@nixpkgs.nixlore.dev> <119902.rc616868760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119902#discussion_r617020363
X-GitHub-Login: tuxinaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/lychee/default.nix b/pkgs/tools/networking/lychee/default.nix
> @@ -7,16 +7,16 @@
> [...]
> +    rev = "f7f9485be0dc9435cee302cc49bb7f8a705fdff8";
> +    sha256 = "0kpwpbv0dqb0p4bxjlcjas6x1n91rdsvy2psrc1nyr1sh6gb1q5j";
>    };
>  
> -  cargoSha256 = "08y2wpm2qgm2jsy257b2p2anxy4q3bj2kfdr5cnb6wnaz9g4ypq2";
> +  cargoSha256 = "1b915zkg41n3azk4hhg6fgc83n7iq8p7drvdyil2m2a4qdjvp9r3";
>  
>    nativeBuildInputs = [ pkg-config ];

Nope :disappointed: 

See: https://gist.github.com/tuxinaut/e7ecfeda91e19bfc7b71c1b7082488a4
