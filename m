From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.subarulink: init at 0.3.11
Date: Mon, 11 Jan 2021 08:17:38 +0000
Message-ID: <108724.rc554879244@nixpkgs.nixlore.dev>
In-Reply-To: <108724.rc554635044@nixpkgs.nixlore.dev>
References: <108724@nixpkgs.nixlore.dev> <108724.rc554635044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108724#discussion_r554879244
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -7219,6 +7221,8 @@ in {
>  
>    subdownloader = callPackage ../development/python-modules/subdownloader { };
>  
> +  subarulink = callPackage ../development/python-modules/subarulink { };

Thanks, fixed.
