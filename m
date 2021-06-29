From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 24.0.2 -> 24.0.3
Date: Tue, 29 Jun 2021 16:45:23 +0000
Message-ID: <128544.c870754945@nixpkgs.nixlore.dev>
In-Reply-To: <128544@nixpkgs.nixlore.dev>
References: <128544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128544#issuecomment-870754945
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128544` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package blacklisted:

- tests.nixos-functions.nixos-test

  8 packages failed to build:

- elixir_ls
- erlang_javac
- erlang_odbc_javac
- mercury
- nixos-install-tools
- notmuch-bower
- plausible
- pleroma

  15 packages built:

- cl
- ejabberd
- elixir (elixir_1_12)
- elixir_1_10
- elixir_1_11
- elixir_1_7
- elixir_1_9
- erlang (erlangR24)
- erlang-ls
- erlang_nox
- erlang_odbc
- mix2nix
- rebar
- rebar3
- wings
