From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phodav_2_0, spice-gtk_libsoup2: drop
Date: Thu, 23 Feb 2023 18:25:37 +0000
Message-ID: <217508.rc1116083682@nixpkgs.nixlore.dev>
In-Reply-To: <217508.rc1115991378@nixpkgs.nixlore.dev>
References: <217508@nixpkgs.nixlore.dev> <217508.rc1115991378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217508#discussion_r1116083682
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10892,8 +10892,6 @@ with pkgs;
>  
>    phodav = callPackage ../tools/networking/phodav { };
>  
> -  phodav_2_0 = callPackage ../tools/networking/phodav/2.0.nix { };

Oh, thanks!
