From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.httpx: 0.19.0 -> 0.21.1
Date: Fri, 05 Nov 2021 20:20:44 +0000
Message-ID: <141974.rc743954986@nixpkgs.nixlore.dev>
In-Reply-To: <141974.rc743909278@nixpkgs.nixlore.dev>
References: <141974@nixpkgs.nixlore.dev> <141974.rc743909278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141974#discussion_r743954986
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/prov/default.nix b/pkgs/development/python-modules/prov/default.nix
> @@ -28,8 +28,16 @@ buildPythonPackage rec {
>      pydot
>    ];
>  
> +
> +  # Multiple tests are out-dated and failing

Thanks
