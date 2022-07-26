From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pip-audit: 2.4.1 -> 2.4.2
Date: Tue, 26 Jul 2022 07:40:12 +0000
Message-ID: <182601.rc929628687@nixpkgs.nixlore.dev>
In-Reply-To: <182601.rc928152457@nixpkgs.nixlore.dev>
References: <182601@nixpkgs.nixlore.dev> <182601.rc928152457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182601#discussion_r929628687
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydeps/default.nix b/pkgs/development/python-modules/pydeps/default.nix
> @@ -10,7 +10,7 @@
>  
>  buildPythonPackage rec {
>    pname = "pydeps";
> -  version = "1.10.18";
> +  version = "1.10.22";

It doesn't have to be bumped here -> #182931
