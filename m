From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.bids-validator: 1.7.2 -> 1.8.0
Date: Fri, 13 Aug 2021 21:08:07 +0000
Message-ID: <133789.c898721142@nixpkgs.nixlore.dev>
In-Reply-To: <133789@nixpkgs.nixlore.dev>
References: <133789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133789#issuecomment-898721142
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133789` at 1dac3843 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.nipype <https://gist.github.com/f55e437f3d8da7481a13363c2335cb02>
- python38Packages.pybids <https://gist.github.com/72a087d09d7ded8665c9fe122af21557>
- python39Packages.nipype <https://gist.github.com/e112974915a805716b1087aaf1a11b6a>
- python39Packages.pybids <https://gist.github.com/526b5a85450467115c4512254b36855f>

  2 packages built successfully:

- python38Packages.bids-validator
- python39Packages.bids-validator

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133789` at 1dac3843 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.nipype <https://gist.github.com/e62ccaaed03184e0dd6a693fa4b3bfb6>
- python38Packages.pybids <https://gist.github.com/c4f7939af6a3df2731ca19c75f17c843>
- python39Packages.nipype <https://gist.github.com/22d3189524d033384555da3aa2818c9a>
- python39Packages.pybids <https://gist.github.com/30d4db926b15c0d0ad3eeffcd49a7ec1>

  2 packages built successfully:

- python38Packages.bids-validator
- python39Packages.bids-validator

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
