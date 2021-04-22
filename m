From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.omnilogic: 0.4.3 -> 0.4.5
Date: Thu, 22 Apr 2021 06:56:29 +0000
Message-ID: <120100.rc618128843@nixpkgs.nixlore.dev>
In-Reply-To: <120100.rc617977867@nixpkgs.nixlore.dev>
References: <120100@nixpkgs.nixlore.dev> <120100.rc617977867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120100#discussion_r618128843
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/omnilogic/default.nix b/pkgs/development/python-modules/omnilogic/default.nix
> @@ -7,7 +7,7 @@
>  
>  buildPythonPackage rec {
>    pname = "omnilogic";
> -  version = "0.4.3";
> +  version = "0.4.5";
>  
>    src = fetchFromGitHub {
>      owner = "djtimca";

Thanks, fixed.
