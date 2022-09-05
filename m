From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmate: Update version
Date: Mon, 05 Sep 2022 16:02:38 +0000
Message-ID: <189870.rc963030142@nixpkgs.nixlore.dev>
In-Reply-To: <189870.rc963011623@nixpkgs.nixlore.dev>
References: <189870@nixpkgs.nixlore.dev> <189870.rc963011623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189870#discussion_r963030142
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/tmate-ssh-server/default.nix b/pkgs/servers/tmate-ssh-server/default.nix
> @@ -3,13 +3,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname = "tmate-ssh-server";
> -  version = "2.3.0";
> +  version = "unstable-2021-10-17";

Thanks for the hint. I sent a request to @nviennot who did the last release.
