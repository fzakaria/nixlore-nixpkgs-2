From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 24.0.2 -> 24.0.3
Date: Sat, 03 Jul 2021 19:58:47 +0000
Message-ID: <128544.c873462296@nixpkgs.nixlore.dev>
In-Reply-To: <128544@nixpkgs.nixlore.dev>
References: <128544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128544#issuecomment-873462296
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128544` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  6 packages failed to build:

- elixir_1_9
- erlang_javac
- erlang_odbc_javac
- mercury
- nixos-install-tools
- notmuch-bower

  17 packages built:

- cl
- ejabberd
- elixir (elixir_1_12)
- elixir_1_10
- elixir_1_11
- elixir_1_7
- elixir_ls
- erlang (erlangR24)
- erlang-ls
- erlang_nox
- erlang_odbc
- mix2nix
- plausible
- pleroma
- rebar
- rebar3
- wings
