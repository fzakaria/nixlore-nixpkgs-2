From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antimicro 2.3 -> antimicroX 3.0
Date: Thu, 06 Aug 2020 15:17:32 +0000
Message-ID: <91776.rc466488574@nixpkgs.nixlore.dev>
In-Reply-To: <91776.rc466478238@nixpkgs.nixlore.dev>
References: <91776@nixpkgs.nixlore.dev> <91776.rc466478238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91776#discussion_r466488574
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25026,7 +25026,7 @@ in
>  
>    android-file-transfer = libsForQt5.callPackage ../tools/filesystems/android-file-transfer { };
>  
> -  antimicro = libsForQt5.callPackage ../tools/misc/antimicro { };

Thanks!
