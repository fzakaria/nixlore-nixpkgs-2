From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mold: wrap so it can find system libraries
Date: Mon, 25 Sep 2023 15:36:08 +0000
Message-ID: <257158.rc1336066790@nixpkgs.nixlore.dev>
In-Reply-To: <257158@nixpkgs.nixlore.dev>
References: <257158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257158#discussion_r1336066790
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -4549,6 +4549,16 @@
>        fingerprint = "4749 0887 CF3B 85A1 6355  C671 78C7 DD40 DF23 FB16";
>      }];
>    };
> +  dpc = {

Looks like you also forgot to add yourself as a maintainer of the package.
