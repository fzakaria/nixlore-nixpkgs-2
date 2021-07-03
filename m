From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.build: 0.3.0 -> 0.5.1
Date: Sat, 03 Jul 2021 04:52:59 +0000
Message-ID: <129044.c873345589@nixpkgs.nixlore.dev>
In-Reply-To: <129044@nixpkgs.nixlore.dev>
References: <129044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129044#issuecomment-873345589
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129044` at d91979fb run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- devpi-client <https://gist.github.com/4a3fc537153f8c2fa13eec316b0478c7>

  4 packages built successfully:

- python38Packages.build
- python38Packages.check-manifest
- python39Packages.build
- python39Packages.check-manifest

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129044` at d91979fb run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- devpi-client <https://gist.github.com/53b805da952cd9facf0952c0504d44e2>

  4 packages built successfully:

- python38Packages.build
- python38Packages.check-manifest
- python39Packages.build
- python39Packages.check-manifest

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
