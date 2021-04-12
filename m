From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proj: 6.3.1 -> 7.2.1 and related updates
Date: Mon, 12 Apr 2021 16:31:21 +0000
Message-ID: <119168.rc611781915@nixpkgs.nixlore.dev>
In-Reply-To: <119168.rc611651610@nixpkgs.nixlore.dev>
References: <119168@nixpkgs.nixlore.dev> <119168.rc611651610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119168#discussion_r611781915
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -16843,8 +16843,6 @@ in
>  
>    proj = callPackage ../development/libraries/proj { };
>  
> -  proj_5 = callPackage ../development/libraries/proj/5.2.nix { };

Done!
