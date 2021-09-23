From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] KDE-frameworks: 5.85 -> 5.86
Date: Thu, 23 Sep 2021 14:36:42 +0000
Message-ID: <137669.rc714863349@nixpkgs.nixlore.dev>
In-Reply-To: <137669.patch.f5dbd04c201f@nixpkgs.nixlore.dev>
References: <137669@nixpkgs.nixlore.dev> <137669.patch.f5dbd04c201f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137669#discussion_r714863349
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/plasma-wayland-protocols/default.nix b/pkgs/development/libraries/plasma-wayland-protocols/default.nix
> @@ -5,11 +5,11 @@
>  
>  mkDerivation rec {
>    pname = "plasma-wayland-protocols";
> -  version = "1.3.0";
> +  version = "1.4.0";

Why is this not part of srcs?
