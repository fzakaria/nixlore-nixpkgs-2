From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_44_=E2=86=92_45?=
Date: Fri, 22 Sep 2023 04:11:22 +0000
Message-ID: <247766.rc1333855780@nixpkgs.nixlore.dev>
In-Reply-To: <247766.rc1333821411@nixpkgs.nixlore.dev>
References: <247766@nixpkgs.nixlore.dev> <247766.rc1333821411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247766#discussion_r1333855780
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/glibmm/2.68.nix b/pkgs/development/libraries/glibmm/2.68.nix
> @@ -13,13 +13,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "glibmm";
> -  version = "2.76.0";

2.68 is the API version
https://gitlab.gnome.org/GNOME/glibmm/-/blob/2.78.0/meson.build?ref_type=tags#L14
