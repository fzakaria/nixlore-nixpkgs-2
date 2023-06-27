From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/base16-schemes unstable-2022-12-16 -> unstable-2023-05-02
Date: Tue, 27 Jun 2023 20:07:30 +0000
Message-ID: <238995.rc1244292447@nixpkgs.nixlore.dev>
In-Reply-To: <238995.rc1238152461@nixpkgs.nixlore.dev>
References: <238995@nixpkgs.nixlore.dev> <238995.rc1238152461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238995#discussion_r1244292447
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/themes/base16-schemes/default.nix b/pkgs/data/themes/base16-schemes/default.nix
> @@ -2,13 +2,13 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "base16-schemes";
> -  version = "unstable-2022-12-16";
> +  version = "unstable-2023-5-2";

It seems like the 0s have disappeared from your last commit.
