From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioeagle: init at 1.1.0, python3Packages.ueagle: init at 0.0.2
Date: Fri, 10 Sep 2021 09:31:26 +0000
Message-ID: <136936.rc706038847@nixpkgs.nixlore.dev>
In-Reply-To: <136936.rc705083506@nixpkgs.nixlore.dev>
References: <136936@nixpkgs.nixlore.dev> <136936.rc705083506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136936#discussion_r706038847
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9076,6 +9076,8 @@ in {
>  
>    ufoprocessor = callPackage ../development/python-modules/ufoprocessor { };
>  
> +  ueagle = callPackage ../development/python-modules/ueagle { };

Thanks, added.
