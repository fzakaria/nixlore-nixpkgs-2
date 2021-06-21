From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] qbe: unstable-2020-10-05 -> unstable-2021-06-17, enable tests, add passthru.tests
Date: Mon, 21 Jun 2021 19:03:57 +0000
Message-ID: <127674.c865273225@nixpkgs.nixlore.dev>
In-Reply-To: <127674@nixpkgs.nixlore.dev>
References: <127674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127674#issuecomment-865273225
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127674` at d2a8d3c6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- qbe <https://gist.github.com/e6178dec9845922ef3b1e786a28809f0>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 127674` at d2a8d3c6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- qbe
