From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Tue, 26 Apr 2022 12:40:41 +0000
Message-ID: <157178.rc858664164@nixpkgs.nixlore.dev>
In-Reply-To: <157178.rc857761579@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev> <157178.rc857761579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#discussion_r858664164
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ortp/default.nix b/pkgs/development/libraries/ortp/default.nix
> @@ -6,15 +6,15 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "ortp";
> -  version = "4.5.1";
> +  version = "5.0.66";

I see, thanks.
