From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddnet: init at 15.5.4
Date: Sat, 16 Oct 2021 18:25:51 +0000
Message-ID: <141815.rc730296608@nixpkgs.nixlore.dev>
In-Reply-To: <141815.patch.9889c07eb3c6@nixpkgs.nixlore.dev>
References: <141815@nixpkgs.nixlore.dev> <141815.patch.9889c07eb3c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141815#discussion_r730296608
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/ddnet/default.nix b/pkgs/games/ddnet/default.nix
> @@ -0,0 +1,73 @@
> +{ lib

> [Arguments should be listed in the order they are used, with the exception of lib, which always goes first.](https://nixos.org/manual/nixpkgs/unstable/#sec-syntax)
