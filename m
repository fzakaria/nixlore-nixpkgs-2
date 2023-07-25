From: "srid" <srid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixci: init at 0.1.3
Date: Tue, 25 Jul 2023 15:12:20 +0000
Message-ID: <244487.rc1273705783@nixpkgs.nixlore.dev>
In-Reply-To: <244487.rc1273604648@nixpkgs.nixlore.dev>
References: <244487@nixpkgs.nixlore.dev> <244487.rc1273604648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244487#discussion_r1273705783
X-GitHub-Login: srid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/nix/devour-flake/default.nix b/pkgs/tools/nix/devour-flake/default.nix
> @@ -0,0 +1,28 @@
> +{ writeShellApplication
> +, fetchFromGitHub
> +, nix,
> +...

Ah okay. Done.
