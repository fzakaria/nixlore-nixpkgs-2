From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR23: 23.3.4.2 -> 23.3.4.3
Date: Wed, 16 Jun 2021 01:17:16 +0000
Message-ID: <127001.c861936386@nixpkgs.nixlore.dev>
In-Reply-To: <127001@nixpkgs.nixlore.dev>
References: <127001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127001#issuecomment-861936386
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127001` at 3c771d28 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- cl <https://gist.github.com/c12338f53345b50ff3195f8690107b7a>
- wings <https://gist.github.com/3959f085172890d0f513688ab3f698b1>

  3 packages built successfully:

- elixir_1_8
- erlangR23
- rabbitmq-server

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127001` at 3c771d28 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- cl
- elixir_1_8
- erlangR23
- rabbitmq-server
- wings
