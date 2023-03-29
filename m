From: "gautaz" <gautaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using both virtualisation.docker.rootless.enable and virtualisation.docker.enableNvidia fails
Date: Wed, 29 Mar 2023 10:41:44 +0000
Message-ID: <223538.c1488358160@nixpkgs.nixlore.dev>
In-Reply-To: <223538@nixpkgs.nixlore.dev>
References: <223538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223538#issuecomment-1488358160
X-GitHub-Login: gautaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello @GTrunSec, yes :-).

As I am still new to NixOS (I am using flakes for my deployments, see https://github.com/gautaz/phoenix/blob/main/flake.nix), I am wondering what is the best way to test your PR.

Would you mind providing me some advices on how to test the PR by modifying the flake I am using?

Some general advices or pointers on how to take into account your modifications while using `nixpkgs.lib.nixosSystem` might be enough.
