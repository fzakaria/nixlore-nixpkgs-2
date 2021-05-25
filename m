From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pyftdi: 0.52.9 -> 0.53.1
Date: Tue, 25 May 2021 14:31:19 +0000
Message-ID: <124379.c847920249@nixpkgs.nixlore.dev>
In-Reply-To: <124379@nixpkgs.nixlore.dev>
References: <124379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124379#issuecomment-847920249
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124379` at 4ca44017 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- expliot

  1 package failed to build:

- home-assistant <https://gist.github.com/864cfc49a2c47f866b06cbc5b9f8fb59>

  10 packages built successfully:

- python38Packages.adext
- python38Packages.alarmdecoder
- python38Packages.pyftdi
- python38Packages.pyi2cflash
- python38Packages.pyspiflash
- python39Packages.adext
- python39Packages.alarmdecoder
- python39Packages.pyftdi
- python39Packages.pyi2cflash
- python39Packages.pyspiflash

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 124379` at 4ca44017 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/f9366f31dac35ffce7d7c569e6f72996>

  11 packages built successfully:

- expliot
- python38Packages.adext
- python38Packages.alarmdecoder
- python38Packages.pyftdi
- python38Packages.pyi2cflash
- python38Packages.pyspiflash
- python39Packages.adext
- python39Packages.alarmdecoder
- python39Packages.pyftdi
- python39Packages.pyi2cflash
- python39Packages.pyspiflash

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
