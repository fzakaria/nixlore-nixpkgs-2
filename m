From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-systemmonitor: init at 5.21.1
Date: Sun, 21 Mar 2021 16:19:55 +0000
Message-ID: <117104.rc598303125@nixpkgs.nixlore.dev>
In-Reply-To: <117104.rc598285757@nixpkgs.nixlore.dev>
References: <117104@nixpkgs.nixlore.dev> <117104.rc598285757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117104#discussion_r598303125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
> @@ -942,13 +942,29 @@ mapAliases ({
> [...]
> +    milou
> +    oxygen
> +    plasma-browser-integration
> +    plasma-desktop
> +    plasma-integration
> +    plasma-nm
> +    plasma-pa
> +    plasma-systemmonitor

If the name is supposed to be not used as an input this fine.
