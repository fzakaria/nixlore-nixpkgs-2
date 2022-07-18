From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/3]_qgis:_3.26.0_=E2=86=92_3.26.1,_qgis-ltr:_3.22.8?= =?utf-8?q?_=E2=86=92_3.22.9?=
Date: Mon, 18 Jul 2022 12:06:40 +0000
Message-ID: <181624.rc923298057@nixpkgs.nixlore.dev>
In-Reply-To: <181624.rc923253096@nixpkgs.nixlore.dev>
References: <181624@nixpkgs.nixlore.dev> <181624.rc923253096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181624#discussion_r923298057
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25526,6 +25519,38 @@ with pkgs;
>  
>    zuki-themes = callPackage ../data/themes/zuki { };
>  
> +  ### APPLICATIONS / GIS

Just skimmed through the file and your pattern seems to be more common than I expected. Thanks for the explanation.
