From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilypond: 2.20.0 -> 2.22.0
Date: Wed, 03 Mar 2021 02:29:35 +0000
Message-ID: <114947.rc586059920@nixpkgs.nixlore.dev>
In-Reply-To: <114947.patch.5a0ba0fa880e@nixpkgs.nixlore.dev>
References: <114947@nixpkgs.nixlore.dev> <114947.patch.5a0ba0fa880e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114947#discussion_r586059920
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
> @@ -9,22 +9,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "lilypond";
> -  version = "2.20.0";
> +  version = "2.23.0";

> We are happy to announce the release of LilyPond 2.23.0. This is termed a development release, but these are usually reliable. If you want to use the current stable version of LilyPond, we recommend using the 2.22.0 version. 

http://lilypond.org/news.html
