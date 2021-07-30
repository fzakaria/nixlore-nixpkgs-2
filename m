From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 24.0.4 -> 24.0.5
Date: Fri, 30 Jul 2021 21:31:15 +0000
Message-ID: <132163.c890164271@nixpkgs.nixlore.dev>
In-Reply-To: <132163@nixpkgs.nixlore.dev>
References: <132163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132163#issuecomment-890164271
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132163` at 4c241a0e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- cl <https://gist.github.com/681d27e5a1c43fd26a27735c26497e9e>
- wings <https://gist.github.com/4cde33ce1850f9a84a170e7f866afc25>

  8 packages skipped due to time constraints:

- erlang-ls
- erlang_javac
- erlang_nox
- erlang_odbc
- erlang_odbc_javac
- mercury
- notmuch-bower
- pleroma

  15 packages built successfully:

- ejabberd
- elixir (elixir_1_12)
- elixir_1_10
- elixir_1_11
- elixir_1_7
- elixir_1_9
- elixir_ls
- elvis-erlang
- erlang (erlangR24)
- erlfmt
- nixos-install-tools
- plausible
- rebar
- rebar3
- tsung

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
