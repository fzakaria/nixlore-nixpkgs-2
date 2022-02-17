From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.ibis-framework: install with poetry
Date: Thu, 17 Feb 2022 11:53:24 +0000
Message-ID: <160132.rc808968484@nixpkgs.nixlore.dev>
In-Reply-To: <160132.rc806812541@nixpkgs.nixlore.dev>
References: <160132@nixpkgs.nixlore.dev> <160132.rc806812541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160132#discussion_r808968484
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ibis-framework/default.nix b/pkgs/development/python-modules/ibis-framework/default.nix
> @@ -136,6 +145,7 @@ buildPythonPackage rec {
>  
>      wait
>  
> +    # TODO: remove when 3.0.0 is released

Done. Thanks!
