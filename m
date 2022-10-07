From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.sentry-sdk: 1.9.9 -> 1.9.10
Date: Fri, 07 Oct 2022 13:56:24 +0000
Message-ID: <194919.rc990120262@nixpkgs.nixlore.dev>
In-Reply-To: <194919.patch.7e3eb4a0f938@nixpkgs.nixlore.dev>
References: <194919@nixpkgs.nixlore.dev> <194919.patch.7e3eb4a0f938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194919#discussion_r990120262
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pandas-stubs/default.nix b/pkgs/development/python-modules/pandas-stubs/default.nix
> @@ -1,39 +1,117 @@
> [...]
> +    matplotlib
> +    openpyxl
> +    scipy
> +    sqlalchemy
> +    tabulate
> +    pyarrow
> +    tables
> +#    pyreadstat

There is an open PR for that IIRC
