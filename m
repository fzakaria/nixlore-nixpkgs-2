From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openxray: update package description
Date: Fri, 11 Dec 2020 07:07:28 +0000
Message-ID: <106439.rc540734511@nixpkgs.nixlore.dev>
In-Reply-To: <106439.rc539608470@nixpkgs.nixlore.dev>
References: <106439@nixpkgs.nixlore.dev> <106439.rc539608470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106439#discussion_r540734511
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/openxray/default.nix b/pkgs/games/openxray/default.nix
> @@ -66,7 +66,7 @@ in stdenv.mkDerivation rec {
>    '';
>  
>    meta = with stdenv.lib; {
> -    description = "X-Ray Engine 1.6 expansion. Original version was used in S.T.A.L.K.E.R.: Call of Pripyat";
> +    description = "Improved version of the X-Ray Engine, the game engine used in the world-famous S.T.A.L.K.E.R. game series by GSC Game World.";

> Disagree on the dot.

Thats the rule. Short descriptions are no sentences and contain no final dot. No arguing. See https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md
