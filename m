From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] freedv: init at 1.6.1
Date: Wed, 20 Oct 2021 21:03:44 +0000
Message-ID: <142368.rc733144621@nixpkgs.nixlore.dev>
In-Reply-To: <142368.r784986590@nixpkgs.nixlore.dev>
References: <142368@nixpkgs.nixlore.dev> <142368.r784986590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142368#discussion_r733144621
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/codec2/default.nix b/pkgs/development/libraries/codec2/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "codec2";
> -  version = "1.0.0";
> +  version = "1.0.1";

This update is part of a separate PR (https://github.com/NixOS/nixpkgs/pull/142377). No need to update it here also.
