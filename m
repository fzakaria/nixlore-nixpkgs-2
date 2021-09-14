From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.ufonormalizer: 0.6.0 -> 0.6.1
Date: Tue, 14 Sep 2021 19:14:13 +0000
Message-ID: <137873.c919441946@nixpkgs.nixlore.dev>
In-Reply-To: <137873@nixpkgs.nixlore.dev>
References: <137873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137873#issuecomment-919441946
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137873` at aee18b94 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- python38Packages.afdko <https://gist.github.com/a34f9b935396dd4e54cae615ae0c7f39>
- python38Packages.nototools <https://gist.github.com/8f4d3cb0f4c76fae4e21de988c2ff2bd>
- python39Packages.afdko <https://gist.github.com/ae0b00096f21f106fc258d76eb11b261>
- python39Packages.nototools <https://gist.github.com/ec6457948742c0dc79018705bf57fec5>
- twitter-color-emoji <https://gist.github.com/420a9089f09e8b779da09da4d3131ef6>

  1 package skipped due to time constraints:

- noto-fonts-emoji

  2 packages built successfully:

- python38Packages.ufonormalizer
- python39Packages.ufonormalizer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137873` at aee18b94 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- noto-fonts-emoji

  6 packages built successfully:

- python38Packages.afdko
- python38Packages.nototools
- python38Packages.ufonormalizer
- python39Packages.afdko
- python39Packages.nototools
- python39Packages.ufonormalizer
