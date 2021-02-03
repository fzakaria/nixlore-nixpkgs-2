From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pillow: 8.0.1 -> 8.1.0
Date: Wed, 03 Feb 2021 17:45:22 +0000
Message-ID: <111655.rc569618741@nixpkgs.nixlore.dev>
In-Reply-To: <111655.rc569577655@nixpkgs.nixlore.dev>
References: <111655@nixpkgs.nixlore.dev> <111655.rc569577655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111655#discussion_r569618741
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pillow/default.nix b/pkgs/development/python-modules/pillow/default.nix
> @@ -5,13 +5,13 @@
> [...]
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "11c5c6e9b02c9dac08af04f093eb5a2f84857df70a7d4a6a6ad461aca803fb9e";
> +    sha256 = "1fnvc07m15fv59bdlkds1q7rl9jrr3cbbn69sfqvzvdpjbknhxl8";
>    };
>  
>    meta = with lib; {

Updated in https://github.com/NixOS/nixpkgs/pull/111655/commits/b5fa81e5c19cd9e8dc720bff95d34105aa77122f.
