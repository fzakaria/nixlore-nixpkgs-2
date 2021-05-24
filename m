From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-upnp-client: 0.17.0 -> 0.18.0
Date: Mon, 24 May 2021 13:59:55 +0000
Message-ID: <124256.c847061741@nixpkgs.nixlore.dev>
In-Reply-To: <124256@nixpkgs.nixlore.dev>
References: <124256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124256#issuecomment-847061741
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124256` at e0092c38 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/abf93e68967e768bf6d043b2e1af5d55>

  4 packages built successfully:

- python38Packages.async-upnp-client
- python38Packages.openhomedevice
- python39Packages.async-upnp-client
- python39Packages.openhomedevice

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124256` at e0092c38 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/f49c432ba436a7951e4fb7649142045a>

  4 packages built successfully:

- python38Packages.async-upnp-client
- python38Packages.openhomedevice
- python39Packages.async-upnp-client
- python39Packages.openhomedevice

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
