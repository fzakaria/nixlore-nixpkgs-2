From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phppgadmin: init at 7.13.0; nixos/phppgadmin: added phppgadmin module using php-fpm and nginx
Date: Sun, 07 Mar 2021 17:39:09 +0000
Message-ID: <115328.rc589063166@nixpkgs.nixlore.dev>
In-Reply-To: <115328.patch.278692147709@nixpkgs.nixlore.dev>
References: <115328@nixpkgs.nixlore.dev> <115328.patch.278692147709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115328#discussion_r589063166
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -5322,6 +5322,12 @@
>      githubId = 1572058;
>      name = "Leonardo Cecchi";
>    };
> +  leonardp = {

Please put this into a separate commit with the message ``maintainers: add leonardp``.
