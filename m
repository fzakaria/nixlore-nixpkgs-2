From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 23.3.2 -> 23.3.3
Date: Fri, 07 May 2021 13:58:05 +0000
Message-ID: <122024.c834421903@nixpkgs.nixlore.dev>
In-Reply-To: <122024@nixpkgs.nixlore.dev>
References: <122024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122024#issuecomment-834421903
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122024` at 3103affa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- cl
- wings

  1 package failed to build:

- ejabberd <https://gist.github.com/1190329e7aa3e269265802732b534cca>

  7 packages skipped due to time constraints:

- erlang_javac
- erlang_nox
- erlang_odbc
- erlang_odbc_javac
- mercury
- notmuch-bower
- rabbitmq-server

  11 packages built successfully:

- elixir (elixir_1_11)
- elixir_1_10
- elixir_1_7
- elixir_1_8
- elixir_1_9
- elixir_ls
- erlang (erlangR23)
- rebar
- rebar3
- relxExe
- tsung

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 122024` at 3103affa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- ejabberd <https://gist.github.com/15bfff082374e81cb2b045b7c501527f>

  7 packages skipped due to time constraints:

- erlang_javac
- erlang_nox
- erlang_odbc
- erlang_odbc_javac
- mercury
- notmuch-bower
- rabbitmq-server

  13 packages built successfully:

- cl
- elixir (elixir_1_11)
- elixir_1_10
- elixir_1_7
- elixir_1_8
- elixir_1_9
- elixir_ls
- erlang (erlangR23)
- rebar
- rebar3
- relxExe
- tsung
- wings

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
