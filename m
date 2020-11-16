From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] haskellPackages.taffybar: overrides to fix build
Date: Mon, 16 Nov 2020 05:27:09 +0000
Message-ID: <103898.rc523906300@nixpkgs.nixlore.dev>
In-Reply-To: <103898.rc523889682@nixpkgs.nixlore.dev>
References: <103898@nixpkgs.nixlore.dev> <103898.rc523889682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103898#discussion_r523906300
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -100362,7 +100362,6 @@ self: {
>         description = "GI friendly Binding to the Cairo library";
>         license = stdenv.lib.licenses.lgpl21;
>         hydraPlatforms = stdenv.lib.platforms.none;

OK done.
