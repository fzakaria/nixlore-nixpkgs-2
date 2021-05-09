From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.async-upnp-client: 0.16.2 -> 0.17.0
Date: Sun, 09 May 2021 21:57:51 +0000
Message-ID: <122393.c835902316@nixpkgs.nixlore.dev>
In-Reply-To: <122393@nixpkgs.nixlore.dev>
References: <122393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122393#issuecomment-835902316
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122393` at 86632357 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/c7ecab37731bb9f2abe876e091f95e41>

  4 packages built successfully:

- python38Packages.async-upnp-client
- python38Packages.openhomedevice
- python39Packages.async-upnp-client
- python39Packages.openhomedevice

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122393` at 86632357 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/2980e938416d07c29d2e9c1f540a4374>

  4 packages built successfully:

- python38Packages.async-upnp-client
- python38Packages.openhomedevice
- python39Packages.async-upnp-client
- python39Packages.openhomedevice

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
