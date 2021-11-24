From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogebra6 6-0-644-0 -> 6-0-676-0
Date: Wed, 24 Nov 2021 14:40:46 +0000
Message-ID: <147202.rc756141207@nixpkgs.nixlore.dev>
In-Reply-To: <147202.patch.a34736a38fb8@nixpkgs.nixlore.dev>
References: <147202@nixpkgs.nixlore.dev> <147202.patch.a34736a38fb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147202#discussion_r756141207
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/geogebra/geogebra6.nix b/pkgs/applications/science/math/geogebra/geogebra6.nix
> @@ -53,9 +52,8 @@ let
>      src = fetchurl {
>        urls = [
>          "https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"
> -        "https://web.archive.org/web/20210406084052/https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"

Updated link:
```
"https://web.archive.org/web/20211124143625/https://download.geogebra.org/installers/6.0/GeoGebra-Classic-6-MacOS-Portable-${version}.zip"
```
