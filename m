From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] GNOME Updates
Date: Sat, 05 Nov 2022 16:22:27 +0000
Message-ID: <199709.rc1014655892@nixpkgs.nixlore.dev>
In-Reply-To: <199709@nixpkgs.nixlore.dev>
References: <199709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199709#discussion_r1014655892
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/tracker/default.nix b/pkgs/development/libraries/tracker/default.nix
> @@ -29,13 +29,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "tracker";
> -  version = "3.4.0";
> +  version = "3.4.1";

This is already on staging: https://github.com/NixOS/nixpkgs/blob/staging/pkgs/development/libraries/tracker/default.nix
