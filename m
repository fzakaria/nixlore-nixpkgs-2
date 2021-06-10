From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argtable: 3.1.5. -> 3.2.1
Date: Thu, 10 Jun 2021 02:15:31 +0000
Message-ID: <126430.c858226857@nixpkgs.nixlore.dev>
In-Reply-To: <126430@nixpkgs.nixlore.dev>
References: <126430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126430#issuecomment-858226857
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126430` at 27b87573 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- clustal-omega <https://gist.github.com/f9a5e33c05f2cd6587ffddbe0cc6cdc0>
- libjson-rpc-cpp <https://gist.github.com/6db4cf9cb00945cbaf8117bda060e422>

  1 package built successfully:

- argtable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126430` at 27b87573 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- clustal-omega <https://gist.github.com/c8a5f2a7664de4c82b21e3dc9145bf68>
- libjson-rpc-cpp <https://gist.github.com/01eeefd2b45e3668b4e9389e1d82cb59>

  1 package built successfully:

- argtable

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
