From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR23: 23.3.4.4 -> 23.3.4.5
Date: Sun, 25 Jul 2021 04:48:38 +0000
Message-ID: <131418.c886146255@nixpkgs.nixlore.dev>
In-Reply-To: <131418@nixpkgs.nixlore.dev>
References: <131418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131418#issuecomment-886146255
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131418` at 53d45d04 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- cl <https://gist.github.com/b85bdb7dc417645527e334c0bf758f38>
- wings <https://gist.github.com/48f2bad5ba0a6dd49067e9cc8b9b469f>

  3 packages built successfully:

- elixir_1_8
- erlangR23
- rabbitmq-server

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131418` at 53d45d04 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- cl
- elixir_1_8
- erlangR23
- rabbitmq-server
- wings
