From: "yshym" <yshym@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tdesktop: 3.4.8 -> 3.5.2
Date: Fri, 11 Feb 2022 21:29:46 +0000
Message-ID: <158191.rc805017211@nixpkgs.nixlore.dev>
In-Reply-To: <158191.rc805012074@nixpkgs.nixlore.dev>
References: <158191@nixpkgs.nixlore.dev> <158191.rc805012074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158191#discussion_r805017211
X-GitHub-Login: yshym
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/abseil-cpp/202103.nix b/pkgs/development/libraries/abseil-cpp/202103.nix
> @@ -9,24 +9,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "abseil-cpp";
> -  version = "20210324.2";
> +  version = "20211102.0";

Oh, yes, of course. It was committed by mistake
