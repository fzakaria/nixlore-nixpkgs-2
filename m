From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pikchr: enable tcl support (and related stuff)
Date: Thu, 19 Jan 2023 20:50:57 +0000
Message-ID: <211550.rc1081851239@nixpkgs.nixlore.dev>
In-Reply-To: <211550.rc1081418607@nixpkgs.nixlore.dev>
References: <211550@nixpkgs.nixlore.dev> <211550.rc1081418607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211550#discussion_r1081851239
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/pikchr/default.nix b/pkgs/tools/graphics/pikchr/default.nix
> @@ -1,6 +1,9 @@
>  { lib
>  , stdenv
>  , fetchurl
> +, tcl
> +

As you wish.
