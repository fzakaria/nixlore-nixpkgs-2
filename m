From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python310Packages.sentry-sdk: 1.9.9 -> 1.9.10
Date: Fri, 07 Oct 2022 13:57:45 +0000
Message-ID: <194919.rc990121838@nixpkgs.nixlore.dev>
In-Reply-To: <194919.rc990120262@nixpkgs.nixlore.dev>
References: <194919@nixpkgs.nixlore.dev> <194919.rc990120262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194919#discussion_r990121838
X-GitHub-Login: fabaff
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

Indeed, https://github.com/NixOS/nixpkgs/pull/192277
