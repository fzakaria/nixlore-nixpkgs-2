From: "KaiHa" <KaiHa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] git-mediate: 1.0.8 -> 1.0.8.1
Date: Mon, 02 Nov 2020 15:45:02 +0000
Message-ID: <102353.rc516063227@nixpkgs.nixlore.dev>
In-Reply-To: <102353.rc515707542@nixpkgs.nixlore.dev>
References: <102353@nixpkgs.nixlore.dev> <102353.rc515707542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102353#discussion_r516063227
X-GitHub-Login: KaiHa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
> @@ -102193,7 +102193,7 @@ self: {
>         description = "Tool to help resolving git conflicts";
>         license = stdenv.lib.licenses.gpl2;
>         hydraPlatforms = stdenv.lib.platforms.none;

@cdepillabout @bhipple Done, you can find my PR [here](https://github.com/NixOS/nixpkgs/pull/102491).
