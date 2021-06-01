From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mechanicalsoup: 1.0.0 -> 1.1.0
Date: Tue, 01 Jun 2021 14:31:46 +0000
Message-ID: <124978.rc643158882@nixpkgs.nixlore.dev>
In-Reply-To: <124978.rc642104309@nixpkgs.nixlore.dev>
References: <124978@nixpkgs.nixlore.dev> <124978.rc642104309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124978#discussion_r643158882
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -4213,7 +4213,7 @@ in {
>  
>    mecab-python3 = callPackage ../development/python-modules/mecab-python3 { };
>  
> -  MechanicalSoup = callPackage ../development/python-modules/MechanicalSoup { };
> +  mechanicalsoup = callPackage ../development/python-modules/mechanicalsoup { };

Done, thanks.
