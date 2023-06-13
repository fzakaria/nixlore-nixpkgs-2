From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muzika: unstable-2023-06-07 -> unstable-2023-11-07
Date: Tue, 13 Jun 2023 11:16:50 +0000
Message-ID: <237537.rc1227955925@nixpkgs.nixlore.dev>
In-Reply-To: <237537@nixpkgs.nixlore.dev>
References: <237537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237537#discussion_r1227955925
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gtk/4.x.nix b/pkgs/development/libraries/gtk/4.x.nix
> @@ -65,7 +65,7 @@ in
>  
>  stdenv.mkDerivation rec {
>    pname = "gtk4";
> -  version = "4.10.3";
> +  version = "4.11.3";

This is unstable GTK version.
