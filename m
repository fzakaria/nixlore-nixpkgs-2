From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [haskell-updates] haskellPackages.pango: Bump version (including deps) to fix build
Date: Sat, 15 Aug 2020 03:01:55 +0000
Message-ID: <95434.c674339152@nixpkgs.nixlore.dev>
In-Reply-To: <95434@nixpkgs.nixlore.dev>
References: <95434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95434#issuecomment-674339152
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just FYI, occasionally we add packages to the top of this list:

https://github.com/NixOS/nixpkgs/blob/d8e0ade97ad89cd7ea4452e41b4abcaf7e04a8b7/pkgs/development/haskell-modules/configuration-hackage2nix.yaml#L45-L78

In the future, this might be slightly easier than manually overriding in configuration-common.nix.
