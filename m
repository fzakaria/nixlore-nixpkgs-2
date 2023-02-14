From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdisplay-info: init at 0.1.0
Date: Tue, 14 Feb 2023 14:14:57 +0000
Message-ID: <216315.rc1105880302@nixpkgs.nixlore.dev>
In-Reply-To: <216315.patch.b4c6ce423b98@nixpkgs.nixlore.dev>
References: <216315@nixpkgs.nixlore.dev> <216315.patch.b4c6ce423b98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216315#discussion_r1105880302
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21248,6 +21248,8 @@ with pkgs;
>  
>    libliftoff = callPackage ../development/libraries/libliftoff { };
>  
> +  libdisplay-info = callPackage ../development/libraries/libdisplay-info { };

Does not look to be in alphabetical order.
