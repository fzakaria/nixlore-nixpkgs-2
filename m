From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.types-requests: 2.25.1 -> 2.25.6
Date: Mon, 09 Aug 2021 07:57:07 +0000
Message-ID: <133227.c895023622@nixpkgs.nixlore.dev>
In-Reply-To: <133227@nixpkgs.nixlore.dev>
References: <133227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133227#issuecomment-895023622
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133227` at f57a3d0f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.censys <https://gist.github.com/e04c21515d706e5d9e7665c7adbb9b72>
- python39Packages.censys <https://gist.github.com/d88be07d45622588dd5bba24000f94d9>
- theharvester <https://gist.github.com/fa2e367e9ec243657b7e3adf498e76ad>

  2 packages built successfully:

- python38Packages.types-requests
- python39Packages.types-requests

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133227` at f57a3d0f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python38Packages.censys <https://gist.github.com/a48e82abaa9fbd98e2207cd677d908e8>
- python39Packages.censys <https://gist.github.com/c10f75be3088bf4ecc42af76c397db69>
- theharvester <https://gist.github.com/d46f98d8f19ec2ea4be97fd525deb6d8>

  2 packages built successfully:

- python38Packages.types-requests
- python39Packages.types-requests

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
