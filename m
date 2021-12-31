From: "harwiltz" <harwiltz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dm-haiku: init at 0.0.5
Date: Fri, 31 Dec 2021 22:21:52 +0000
Message-ID: <151819.rc777060835@nixpkgs.nixlore.dev>
In-Reply-To: <151819.rc777060597@nixpkgs.nixlore.dev>
References: <151819@nixpkgs.nixlore.dev> <151819.rc777060597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151819#discussion_r777060835
X-GitHub-Login: harwiltz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/optax/default.nix b/pkgs/development/python-modules/optax/default.nix
> @@ -0,0 +1,46 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +<<<<<<< HEAD
> +=======
> +, numpy
> +>>>>>>> 609016d06e4 (python3Packages.dm_haiku: init at 0.0.5)

Does it ever... boy have I messed up with git royally today... 

Pushed an update, thanks for pointing this out.
