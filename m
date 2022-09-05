From: "cw789" <cw789@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir_1_14: init at 1.14.0
Date: Mon, 05 Sep 2022 06:54:09 +0000
Message-ID: <189355.rc962543728@nixpkgs.nixlore.dev>
In-Reply-To: <189355.rc962343398@nixpkgs.nixlore.dev>
References: <189355@nixpkgs.nixlore.dev> <189355.rc962343398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189355#discussion_r962543728
X-GitHub-Login: cw789
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/elixir/1.14.nix b/pkgs/development/interpreters/elixir/1.14.nix
> @@ -0,0 +1,10 @@
> +{ mkDerivation }:
> +
> +# How to obtain `sha256`:
> +# nix-prefetch-url --unpack https://github.com/elixir-lang/elixir/archive/v${version}.tar.gz

Sorry, this was added by me a while ago.
I do not often contribute and this way it was easier for me (lower the barrier).

So please remove.
