From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agdarsec: init at 0.4.1
Date: Mon, 15 Feb 2021 20:23:36 +0000
Message-ID: <100351.rc576407440@nixpkgs.nixlore.dev>
In-Reply-To: <100351.rc575334316@nixpkgs.nixlore.dev>
References: <100351@nixpkgs.nixlore.dev> <100351.rc575334316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100351#discussion_r576407440
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/agda/agdarsec/default.nix b/pkgs/development/libraries/agda/agdarsec/default.nix
> @@ -0,0 +1,28 @@
> +{ lib, mkDerivation, fetchFromGitHub
> +, standard-library }:
> +
> +mkDerivation rec {
> +  version = "0.4.1";
> +  pname = "agdarsec";

Done.
