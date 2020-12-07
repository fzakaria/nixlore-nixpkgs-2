From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] linphone: unstable-2020-03-06 -> 4.2.4
Date: Mon, 07 Dec 2020 18:51:09 +0000
Message-ID: <106267.rc537745421@nixpkgs.nixlore.dev>
In-Reply-To: <106267.patch.abb4ae4e9f7a@nixpkgs.nixlore.dev>
References: <106267@nixpkgs.nixlore.dev> <106267.patch.abb4ae4e9f7a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106267#discussion_r537745421
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/belcard/default.nix b/pkgs/development/libraries/belcard/default.nix
> @@ -7,7 +7,7 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "belcard";
> -  version = "4.4.0";
> +  version = "4.4.13";

I didn't forget to update the hash, but apparently boths tags point to the same revision.
