From: "Etjean" <Etjean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] python3Packages.aesara: init at 2.4.0
Date: Fri, 18 Feb 2022 14:49:24 +0000
Message-ID: <160155.rc810067137@nixpkgs.nixlore.dev>
In-Reply-To: <160155.rc807854626@nixpkgs.nixlore.dev>
References: <160155@nixpkgs.nixlore.dev> <160155.rc807854626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160155#discussion_r810067137
X-GitHub-Login: Etjean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5054,6 +5062,8 @@ in {
>  
>    minidump = callPackage ../development/python-modules/minidump { };
>  
> +  miniKanren = callPackage ../development/python-modules/miniKanren { };

Ok, thanks
