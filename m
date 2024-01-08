From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] folly: 2023.02.27.00 -> 2024.01.08.00
Date: Mon, 08 Jan 2024 12:02:20 +0000
Message-ID: <258942.rc1444513291@nixpkgs.nixlore.dev>
In-Reply-To: <258942.rc1381564557@nixpkgs.nixlore.dev>
References: <258942@nixpkgs.nixlore.dev> <258942.rc1381564557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258942#discussion_r1444513291
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/folly/default.nix b/pkgs/development/libraries/folly/default.nix
> @@ -23,13 +23,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "folly";
> -  version = "2023.02.27.00";
> +  version = "2023.10.02.00";

Upgraded to: 2024.01.01.00
/cc @wegank @FliegendeWurst
