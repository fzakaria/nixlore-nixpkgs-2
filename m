From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-requests: 2.25.0 -> 2.25.1
Date: Sun, 01 Aug 2021 20:48:45 +0000
Message-ID: <132346.c890584339@nixpkgs.nixlore.dev>
In-Reply-To: <132346@nixpkgs.nixlore.dev>
References: <132346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132346#issuecomment-890584339
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132346` at a7b75189 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.censys <https://gist.github.com/ab9db2245acae69a2f7afd8ffb39e2d7>
- python39Packages.censys <https://gist.github.com/1f1a3c2b6c4ddfef291014fb104b5ef7>
- theharvester <https://gist.github.com/78d3c339dca73fd6869e81d8f4b6c196>

  2 packages built successfully:

- python38Packages.types-requests
- python39Packages.types-requests

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132346` at a7b75189 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.censys <https://gist.github.com/1cf2bd96a428186a13a597093b26d28e>
- python39Packages.censys <https://gist.github.com/354f8725b3b4eec7bad06b5312d9185c>
- theharvester <https://gist.github.com/c3a713fd12aaaec88dc9ea142dcb9732>

  2 packages built successfully:

- python38Packages.types-requests
- python39Packages.types-requests

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
