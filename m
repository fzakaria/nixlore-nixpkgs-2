From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hydrus: 497 -> 500
Date: Wed, 28 Sep 2022 22:15:12 +0000
Message-ID: <190204.rc982904785@nixpkgs.nixlore.dev>
In-Reply-To: <190204.patch.41a6b4d1e58e@nixpkgs.nixlore.dev>
References: <190204@nixpkgs.nixlore.dev> <190204.patch.41a6b4d1e58e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190204#discussion_r982904785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/hydrus/default.nix b/pkgs/applications/graphics/hydrus/default.nix
> @@ -10,14 +10,14 @@
> [...]
>      owner = "hydrusnetwork";
>      repo = "hydrus";
>      rev = "refs/tags/v${version}";
> -    sha256 = "sha256-dQ6a3jys6V1ihT6q8FUaX7jOA1ZDZdX5EUy03ILk7vM=";
> +    sha256 = "sha256-gsOto37++++ucpDC0ri3HhROp7v6qlHENjFvsbuyM6k=";
>    };
>  
>    nativeBuildInputs = [

Is nose really a runtime dependency?
