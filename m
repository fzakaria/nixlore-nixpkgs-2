From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qtkeychain: 0.9.1 -> 0.12.0
Date: Wed, 04 Aug 2021 20:07:50 +0000
Message-ID: <132457.rc682923038@nixpkgs.nixlore.dev>
In-Reply-To: <132457.rc682691668@nixpkgs.nixlore.dev>
References: <132457@nixpkgs.nixlore.dev> <132457.rc682691668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132457#discussion_r682923038
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -18140,8 +18140,6 @@ in
>    qtEnv = qt5.env;
>    qt5Full = qt5.full;
>  
> -  qtkeychain = callPackage ../development/libraries/qtkeychain { };

done
