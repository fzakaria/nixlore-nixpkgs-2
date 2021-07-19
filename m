From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: 5.12 -> 5.13
Date: Mon, 19 Jul 2021 06:45:49 +0000
Message-ID: <130603.c882285496@nixpkgs.nixlore.dev>
In-Reply-To: <130603@nixpkgs.nixlore.dev>
References: <130603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130603#issuecomment-882285496
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130603` at 3ed08b05 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gcl_2_6_13_pre <https://gist.github.com/62f2f804205e05e3857d1618d06bb266>

  5 packages built successfully:

- libabigail
- nixos-install-tools
- strace
- tests.trivial
- timedoctor

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130603` at 3ed08b05 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- gcl_2_6_13_pre
- libabigail
- nixos-install-tools
- strace
