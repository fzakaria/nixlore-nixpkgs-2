From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsflash: 2.3.1 -> 3.0.2
Date: Sun, 08 Oct 2023 15:51:57 +0000
Message-ID: <258567.rc1349738117@nixpkgs.nixlore.dev>
In-Reply-To: <258567.rc1344886480@nixpkgs.nixlore.dev>
References: <258567@nixpkgs.nixlore.dev> <258567.rc1344886480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258567#discussion_r1349738117
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsflash/default.nix b/pkgs/applications/networking/feedreaders/newsflash/default.nix
> @@ -24,22 +24,24 @@
> [...]
>      owner = "news-flash";
>      repo = "news_flash_gtk";
>      rev = "refs/tags/v.${finalAttrs.version}";
> -    sha256 = "sha256-JUAlDc2mp8M0vjiWcDoyBw/sKCmd4J8e9wEwZoiW0AE=";
> +    sha256 = "sha256-tJKr2bGkdpEb+25eN0ZfHhEDl5Zdf8fdaC/rNMbH8Ws=";
>    };
>  
> +  cargoHash = "sha256-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX=";

removed
