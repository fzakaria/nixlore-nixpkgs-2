From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma5Packages.plasmaMobileGear: 22.11 -> 23.01.0
Date: Fri, 03 Feb 2023 04:03:04 +0000
Message-ID: <214284.rc1095333481@nixpkgs.nixlore.dev>
In-Reply-To: <214284.rc1095276934@nixpkgs.nixlore.dev>
References: <214284@nixpkgs.nixlore.dev> <214284.rc1095276934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214284#discussion_r1095333481
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/plasma-mobile/tokodon.nix b/pkgs/applications/plasma-mobile/tokodon.nix
> @@ -34,14 +34,14 @@
>  libsForQt5.mkDerivation rec {
>    pname = "tokodon";
>  
> -  version = "22.11.2";
> +  version = "23.01.0";

> we can delay deciding what happens with Tokodon to when Plasma Mobile Gear is torn down

Makes sense to me.
