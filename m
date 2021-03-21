From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Sun, 21 Mar 2021 00:48:55 +0000
Message-ID: <117081.rc598201130@nixpkgs.nixlore.dev>
In-Reply-To: <117081.patch.42ec0544982e@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev> <117081.patch.42ec0544982e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#discussion_r598201130
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/documentation/gnome-user-docs/default.nix b/pkgs/data/documentation/gnome-user-docs/default.nix
> @@ -9,11 +9,11 @@
> [...]
>    pname = "gnome-user-docs";
> -  version = "3.38.2";
> +  version = "40.0";
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/gnome-user-docs/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> -    sha256 = "1h9lyn80zccmgi6gpymabgrcj7km0sb1axll5z490qnx74xbn37m";
> +    sha256 = "0000000000000000000000000000000000000000000000000000000000000000";

And you missed that hash.
