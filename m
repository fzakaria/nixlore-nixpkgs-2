From: "Martchus" <Martchus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtutilities: 6.3.0 -> 6.3.3
Date: Wed, 10 Mar 2021 15:22:44 +0000
Message-ID: <115497.rc591615082@nixpkgs.nixlore.dev>
In-Reply-To: <115497.patch.fca1305251ae@nixpkgs.nixlore.dev>
References: <115497@nixpkgs.nixlore.dev> <115497.patch.fca1305251ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115497#discussion_r591615082
X-GitHub-Login: Martchus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qtutilities/default.nix b/pkgs/development/libraries/qtutilities/default.nix
> @@ -27,7 +26,7 @@ stdenv.mkDerivation rec {
>    meta = with lib; {
>      homepage = "https://github.com/Martchus/qtutilities";
>      description = "Common C++ classes and routines used by @Martchus' applications featuring argument parser, IO and conversion utilities";

I'd like to note that this is actually the description of c++utilities and not the one of qtutilities.
