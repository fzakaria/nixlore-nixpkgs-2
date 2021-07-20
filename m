From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] strace: 5.12 -> 5.13
Date: Tue, 20 Jul 2021 18:49:11 +0000
Message-ID: <130798.c883616180@nixpkgs.nixlore.dev>
In-Reply-To: <130798@nixpkgs.nixlore.dev>
References: <130798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130798#issuecomment-883616180
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130798` at b52c349b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gcl_2_6_13_pre <https://gist.github.com/bc2a8c08658579f61903e751f15c51f0>

  4 packages built successfully:

- libabigail
- nixos-install-tools
- strace
- tests.trivial

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130798` at b52c349b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- gcl_2_6_13_pre
- libabigail
- nixos-install-tools
- strace
