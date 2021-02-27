From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pymfy: init at 0.9.4
Date: Sat, 27 Feb 2021 14:17:00 +0000
Message-ID: <113799.rc584127971@nixpkgs.nixlore.dev>
In-Reply-To: <113799.patch.2430a647eb1f@nixpkgs.nixlore.dev>
References: <113799@nixpkgs.nixlore.dev> <113799.patch.2430a647eb1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113799#discussion_r584127971
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5708,7 +5708,11 @@ in {
> 
>    pymetno = callPackage ../development/python-modules/pymetno { };
> 
> +<<<<<<< HEAD
>    pymitv = callPackage ../development/python-modules/pymitv { };
> +=======

You did not cleanly resolve the merge conflict.
