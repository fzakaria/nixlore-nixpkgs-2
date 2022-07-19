From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] way-displays 1.5.3 -> 1.6.0
Date: Tue, 19 Jul 2022 11:37:11 +0000
Message-ID: <182041.rc924388827@nixpkgs.nixlore.dev>
In-Reply-To: <182041.patch.a0a396fdb76e@nixpkgs.nixlore.dev>
References: <182041@nixpkgs.nixlore.dev> <182041.patch.a0a396fdb76e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182041#discussion_r924388827
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/way-displays/default.nix b/pkgs/tools/wayland/way-displays/default.nix
> @@ -18,10 +18,6 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-5A0qZRpWw3Deo9cGqGULpQMoPCVh85cWE/wJ5XSbVJk=";

you need to update the sha
