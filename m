From: "hitsmaxft" <hitsmaxft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] antidote: init at 1.8.6
Date: Thu, 01 Jun 2023 15:59:33 +0000
Message-ID: <234462.rc1213373414@nixpkgs.nixlore.dev>
In-Reply-To: <234462.rc1212302449@nixpkgs.nixlore.dev>
References: <234462@nixpkgs.nixlore.dev> <234462.rc1212302449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234462#discussion_r1213373414
X-GitHub-Login: hitsmaxft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/antidote/default.nix b/pkgs/shells/zsh/antidote/default.nix
> @@ -0,0 +1,39 @@
> +{ lib, stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {

fixed [62ac840f8d76c44aef341045dc4aff02aa5ed104](https://github.com/NixOS/nixpkgs/pull/234462/commits/62ac840f8d76c44aef341045dc4aff02aa5ed104)
