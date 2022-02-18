From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.pyarrow: enable more dependencies
Date: Fri, 18 Feb 2022 02:03:11 +0000
Message-ID: <160465.rc809617532@nixpkgs.nixlore.dev>
In-Reply-To: <160465.rc809233512@nixpkgs.nixlore.dev>
References: <160465@nixpkgs.nixlore.dev> <160465.rc809233512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160465#discussion_r809617532
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyarrow/default.nix b/pkgs/development/python-modules/pyarrow/default.nix
> @@ -75,3 +112,5 @@ buildPythonPackage rec {
>      maintainers = with maintainers; [ veprbl cpcloud ];
>    };
>  }
> +
> +

Still not fixed
