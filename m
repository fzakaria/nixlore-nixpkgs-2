From: "binarydigitz01" <binarydigitz01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] airshipper: 0.7.0 -> 0.10.0
Date: Tue, 06 Dec 2022 05:17:51 +0000
Message-ID: <204725.rc1040480564@nixpkgs.nixlore.dev>
In-Reply-To: <204725.rc1040423093@nixpkgs.nixlore.dev>
References: <204725@nixpkgs.nixlore.dev> <204725.rc1040423093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204725#discussion_r1040480564
X-GitHub-Login: binarydigitz01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/airshipper/default.nix b/pkgs/games/airshipper/default.nix
> @@ -68,7 +63,7 @@ rustPlatform.buildRustPackage rec {
>          libXcursor
>        ];
>      in
> -    ''
> +      ''

You are right, indentation problems on my part
