From: "YisuiDenghua" <YisuiDenghua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hmcl-bin: init at 3.5.3.227
Date: Sun, 02 Oct 2022 05:12:04 +0000
Message-ID: <193920.rc985179977@nixpkgs.nixlore.dev>
In-Reply-To: <193920.rc985112206@nixpkgs.nixlore.dev>
References: <193920@nixpkgs.nixlore.dev> <193920.rc985112206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193920#discussion_r985179977
X-GitHub-Login: YisuiDenghua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hmcl-bin/default.nix b/pkgs/games/hmcl-bin/default.nix
> @@ -0,0 +1,61 @@
> +{ lib
> +, stdenv
> +, file
> +, fetchurl
> +, makeWrapper
> +, jdk
> +, alsaLib

Fixed, thanks.
