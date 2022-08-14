From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.mistune: 0.8.4 -> 2.0.4
Date: Sun, 14 Aug 2022 16:25:45 +0000
Message-ID: <186272.rc945313021@nixpkgs.nixlore.dev>
In-Reply-To: <186272.rc944559793@nixpkgs.nixlore.dev>
References: <186272@nixpkgs.nixlore.dev> <186272.rc944559793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186272#discussion_r945313021
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/m2r/default.nix b/pkgs/development/python-modules/m2r/default.nix
> @@ -38,7 +38,7 @@ buildPythonPackage rec {
>      homepage = "https://github.com/miyakogi/m2r";
>      description = "Markdown to reStructuredText converter";
>      license = licenses.mit;
> -    maintainers = with maintainers; [ SuperSandro2000 ];
> +    maintainers = with maintainers; [ AndersonTorres SuperSandro2000 ];

@AndersonTorres Do you want me to remove your name?
