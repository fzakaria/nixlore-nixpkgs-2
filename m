From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gruvbox-gtk-theme: unstable-2022-12-09 -> unstable-2023-05-26
Date: Wed, 19 Jul 2023 14:55:53 +0000
Message-ID: <244163.rc1268200499@nixpkgs.nixlore.dev>
In-Reply-To: <244163.patch.fda612bb4807@nixpkgs.nixlore.dev>
References: <244163@nixpkgs.nixlore.dev> <244163.patch.fda612bb4807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244163#discussion_r1268200499
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/gruvbox-gtk-theme/default.nix b/pkgs/data/themes/gruvbox-gtk-theme/default.nix
> @@ -6,13 +6,13 @@
>  }:
>  stdenvNoCC.mkDerivation rec {
>    pname = "gruvbox-gtk-theme";
> -  version = "unstable-2022-12-09";
> +  version = "unstable-2023-5-26";

```suggestion
  version = "unstable-2023-05-26";
```
