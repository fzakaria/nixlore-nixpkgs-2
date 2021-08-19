From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.bids-validator: 1.8.0 -> 1.8.2
Date: Thu, 19 Aug 2021 04:20:07 +0000
Message-ID: <134601.c901597522@nixpkgs.nixlore.dev>
In-Reply-To: <134601@nixpkgs.nixlore.dev>
References: <134601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134601#issuecomment-901597522
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134601` at 8e2ec78c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.nipype <https://gist.github.com/818fba9992b184c7e6c640cbba35890c>
- python38Packages.pybids <https://gist.github.com/53adc635f3705b9dd57903b4be071f4e>
- python39Packages.nipype <https://gist.github.com/3d1b87e4b6ad9728eb0a6e97538f9e28>
- python39Packages.pybids <https://gist.github.com/0ed0ae6b04d81a9240b530aa317dfc65>

  2 packages built successfully:

- python38Packages.bids-validator
- python39Packages.bids-validator

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134601` at 8e2ec78c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.nipype <https://gist.github.com/f900051ca0f191931dc7c83e387770bd>
- python38Packages.pybids <https://gist.github.com/cb661a661b7cac34242a5ca454a99350>
- python39Packages.nipype <https://gist.github.com/a5e036841d0faca140d326c1d576973b>
- python39Packages.pybids <https://gist.github.com/fc106566aba6db619126e234b41bd435>

  2 packages built successfully:

- python38Packages.bids-validator
- python39Packages.bids-validator

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
