From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spdx-license-list-data: 3.11 -> 3.12
Date: Thu, 18 Mar 2021 12:58:41 +0000
Message-ID: <116729.rc596843637@nixpkgs.nixlore.dev>
In-Reply-To: <116729.rc596840299@nixpkgs.nixlore.dev>
References: <116729@nixpkgs.nixlore.dev> <116729.rc596840299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116729#discussion_r596843637
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/misc/spdx-license-list-data/default.nix b/pkgs/data/misc/spdx-license-list-data/default.nix
> @@ -2,25 +2,30 @@
> [...]
>      owner = "spdx";
>      repo = "license-list-data";
>      rev = "v${version}";
> -    sha256 = "1iwyqhh6lh51a47mhfy98zvjan8yjsvlym8qz0isx2i1zzxlj47a";
> +    sha256 = "09xci8dzblg3d30jf7s43zialbcxlxly03zrkiymcvnzixg8v48f";
>    };
>  
>    phases = [ "unpackPhase" "installPhase" ];

I have removed this one.
