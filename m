From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gamepad-tool: init at 1.2
Date: Sat, 03 Jun 2023 13:38:52 +0000
Message-ID: <235580.rc1215537101@nixpkgs.nixlore.dev>
In-Reply-To: <235580.rc1215366292@nixpkgs.nixlore.dev>
References: <235580@nixpkgs.nixlore.dev> <235580.rc1215366292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235580#discussion_r1215537101
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gamepad-tool/default.nix b/pkgs/games/gamepad-tool/default.nix
> @@ -0,0 +1,46 @@
> +{ stdenv, fetchurl, dpkg, lib, qt5, autoPatchelfHook, SDL2 }:

good idea. Changed :+1:
