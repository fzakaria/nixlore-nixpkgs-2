From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Bulk updates
Date: Mon, 10 Jul 2023 03:37:08 +0000
Message-ID: <242545.rc1257682037@nixpkgs.nixlore.dev>
In-Reply-To: <242545.rc1257570338@nixpkgs.nixlore.dev>
References: <242545@nixpkgs.nixlore.dev> <242545.rc1257570338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242545#discussion_r1257682037
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/txr/default.nix b/pkgs/tools/text/txr/default.nix
> @@ -7,11 +7,11 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "txr";
> -  version = "288";
> +  version = "289";
>  
>    src = fetchurl {
>      url = "http://www.kylheku.com/cgit/txr/snapshot/txr-${finalAttrs.version}.tar.bz2";

Done
