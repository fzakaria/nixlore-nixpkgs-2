From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_000/100]_GNOME:_3.38_=E2=86=92_40?=
Date: Sun, 21 Mar 2021 00:48:42 +0000
Message-ID: <117081.rc598201125@nixpkgs.nixlore.dev>
In-Reply-To: <117081.patch.9bc1016303eb@nixpkgs.nixlore.dev>
References: <117081@nixpkgs.nixlore.dev> <117081.patch.9bc1016303eb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117081#discussion_r598201125
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gedit/default.nix b/pkgs/desktops/gnome-3/apps/gedit/default.nix
> @@ -23,11 +23,11 @@
> [...]
>    pname = "gedit";
> -  version = "3.38.1";
> +  version = "40.0";
>  
>    src = fetchurl {
>      url = "mirror://gnome/sources/gedit/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
> -    sha256 = "0kc48a399achcz6vlqq0jk0b8ixbrzyv9xb22s5av76m5hyqalq0";
> +    sha256 = "0000000000000000000000000000000000000000000000000000000000000000";

And you missed that hash.
