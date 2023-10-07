From: "foo-dogsquared" <foo-dogsquared@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moar: 1.17.0 -> 1.17.1
Date: Sat, 07 Oct 2023 09:58:56 +0000
Message-ID: <258162.rc1349498197@nixpkgs.nixlore.dev>
In-Reply-To: <258162.rc1341945533@nixpkgs.nixlore.dev>
References: <258162@nixpkgs.nixlore.dev> <258162.rc1341945533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258162#discussion_r1349498197
X-GitHub-Login: foo-dogsquared
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6017,8 +6017,6 @@ with pkgs;
>  
>    mmctl = callPackage ../tools/misc/mmctl { };
>  
> -  moar = callPackage ../tools/misc/moar { };

Got it.
