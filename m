From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CuboCore.packages: added
Date: Wed, 11 Aug 2021 11:10:15 +0000
Message-ID: <133118.rc686729352@nixpkgs.nixlore.dev>
In-Reply-To: <133118.rc686637183@nixpkgs.nixlore.dev>
References: <133118@nixpkgs.nixlore.dev> <133118.rc686637183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133118#discussion_r686729352
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/cubocore-packages.nix b/pkgs/top-level/cubocore-packages.nix
> @@ -0,0 +1,93 @@
> +{ newScope, lxqt, lib, libsForQt5 }:

Most of the lines below are not formatted with the right amount of spaces. You can use nixpkgs-fmt to get it right.
