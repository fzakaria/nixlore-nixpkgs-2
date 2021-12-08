From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pre-commit: fix hook-tmpl
Date: Wed, 08 Dec 2021 20:10:36 +0000
Message-ID: <148353.rc765210626@nixpkgs.nixlore.dev>
In-Reply-To: <148353.patch.6b35a13f6e17@nixpkgs.nixlore.dev>
References: <148353@nixpkgs.nixlore.dev> <148353.patch.6b35a13f6e17@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148353#discussion_r765210626
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/wlc/default.nix b/pkgs/tools/misc/wlc/default.nix
> @@ -1,6 +1,4 @@
> -{ lib
> -, python3
> -}:

no need to change this
