From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libressl_3_2: init at 3.2.5, libressl_3_1: 3.1.4 -> 3.1.5
Date: Thu, 07 Jan 2021 19:44:39 +0000
Message-ID: <101510.rc553548839@nixpkgs.nixlore.dev>
In-Reply-To: <101510.rc513734827@nixpkgs.nixlore.dev>
References: <101510@nixpkgs.nixlore.dev> <101510.rc513734827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101510#discussion_r553548839
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -14793,11 +14793,11 @@ in
>  
>    inherit (callPackages ../development/libraries/libressl { })
>      libressl_3_0
> -    libressl_3_1;

Done.
