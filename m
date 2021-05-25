From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GIS: random bumps
Date: Tue, 25 May 2021 18:52:39 +0000
Message-ID: <124299.rc639101817@nixpkgs.nixlore.dev>
In-Reply-To: <124299.patch.0492987aea85@nixpkgs.nixlore.dev>
References: <124299@nixpkgs.nixlore.dev> <124299.patch.0492987aea85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124299#discussion_r639101817
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -17442,6 +17444,8 @@ in
>  
>    proj = callPackage ../development/libraries/proj { };
>  
> +  proj7 = callPackage ../development/libraries/proj/7.nix { };

proj_7
