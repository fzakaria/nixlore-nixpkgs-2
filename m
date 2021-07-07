From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.furl: 2.1.0 -> 2.1.2
Date: Wed, 07 Jul 2021 15:07:10 +0000
Message-ID: <129540.c875684673@nixpkgs.nixlore.dev>
In-Reply-To: <129540@nixpkgs.nixlore.dev>
References: <129540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129540#issuecomment-875684673
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129540` at 992fb225 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.sopel <https://gist.github.com/f42a7baa121404accc5f6825dba4e5d8>
- python39Packages.sopel <https://gist.github.com/04a3b635266797dfda56bc0193b28cb6>

  19 packages built successfully:

- ansible (ansible_2_11 ,python38Packages.ansible-core)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_10 (python38Packages.ansible-base)
- etesync-dav
- python38Packages.etesync
- python38Packages.furl
- python38Packages.geoip2
- python38Packages.mocket
- python38Packages.pook
- ttp (python38Packages.ttp)
- python39Packages.ansible-base
- python39Packages.ansible-core
- python39Packages.ansible-lint
- python39Packages.etesync
- python39Packages.furl
- python39Packages.geoip2
- python39Packages.mocket
- python39Packages.pook
- python39Packages.ttp

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129540` at 992fb225 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.sopel <https://gist.github.com/6634516dd5f73179dac189ad7fe0d10c>
- python39Packages.sopel <https://gist.github.com/8eb3a8df2244abb0e7c85245d4448eeb>

  19 packages built successfully:

- ansible (ansible_2_11 ,python38Packages.ansible-core)
- ansible-lint (python38Packages.ansible-lint)
- ansible_2_10 (python38Packages.ansible-base)
- etesync-dav
- python38Packages.etesync
- python38Packages.furl
- python38Packages.geoip2
- python38Packages.mocket
- python38Packages.pook
- ttp (python38Packages.ttp)
- python39Packages.ansible-base
- python39Packages.ansible-core
- python39Packages.ansible-lint
- python39Packages.etesync
- python39Packages.furl
- python39Packages.geoip2
- python39Packages.mocket
- python39Packages.pook
- python39Packages.ttp

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
