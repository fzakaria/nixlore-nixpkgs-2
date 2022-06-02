From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] famistudio: init at 3.3.0
Date: Thu, 02 Jun 2022 21:05:12 +0000
Message-ID: <147489.rc888412702@nixpkgs.nixlore.dev>
In-Reply-To: <147489.rc888361995@nixpkgs.nixlore.dev>
References: <147489@nixpkgs.nixlore.dev> <147489.rc888361995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147489#discussion_r888412702
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -26107,6 +26107,8 @@ with pkgs;
>  
>    faircamp = callPackage ../applications/misc/faircamp { };
>  
> +  famistudio-bin = callPackage ../applications/audio/famistudio/bin.nix { };

Done.
