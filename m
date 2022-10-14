From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yosys: 0.20 -> 0.22
Date: Fri, 14 Oct 2022 22:31:11 +0000
Message-ID: <194591.rc996197268@nixpkgs.nixlore.dev>
In-Reply-To: <194591.rc995785346@nixpkgs.nixlore.dev>
References: <194591@nixpkgs.nixlore.dev> <194591.rc995785346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194591#discussion_r996197268
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/abc/default.nix b/pkgs/applications/science/logic/abc/default.nix
> @@ -4,13 +4,13 @@
>  
>  stdenv.mkDerivation rec {
>    pname   = "abc-verifier";
> -  version = "2022.07.27";
> +  version = "2022.09.08";

Thanks for noticing.
