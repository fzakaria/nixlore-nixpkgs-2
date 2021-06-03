From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlangR23: 23.3.4.1 -> 23.3.4.2
Date: Thu, 03 Jun 2021 00:22:46 +0000
Message-ID: <125430.c853466882@nixpkgs.nixlore.dev>
In-Reply-To: <125430@nixpkgs.nixlore.dev>
References: <125430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125430#issuecomment-853466882
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125430` at 477837e0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- cl <https://gist.github.com/1da2ffd89bca52dc77bcb83341280e1e>
- wings <https://gist.github.com/e06991f448666b0f5c81dea567988e3d>

  3 packages built successfully:

- elixir_1_8
- erlangR23
- rabbitmq-server

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
