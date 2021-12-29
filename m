From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] icestorm: update homepage
Date: Wed, 29 Dec 2021 01:22:13 +0000
Message-ID: <152483.rc776119328@nixpkgs.nixlore.dev>
In-Reply-To: <152483.patch.7c517f25cef9@nixpkgs.nixlore.dev>
References: <152483@nixpkgs.nixlore.dev> <152483.patch.7c517f25cef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152483#discussion_r776119328
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/embedded/fpga/icestorm/default.nix b/pkgs/development/embedded/fpga/icestorm/default.nix
> @@ -62,7 +62,7 @@ stdenv.mkDerivation rec {
>        FPGAs and providing simple tools for analyzing and
>        creating bitstream files.
>      '';
> -    homepage    = "http://www.clifford.at/icestorm/";
> +    homepage    = "https://github.com/YosysHQ/icestorm/";

I think the homepage has been moved to http://bygone.clairexen.net/icestorm/, but yeah no https...
