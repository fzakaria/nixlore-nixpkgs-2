From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tor: 0.4.5.7 -> 0.4.6.6
Date: Wed, 30 Jun 2021 18:13:21 +0000
Message-ID: <128791.c871623700@nixpkgs.nixlore.dev>
In-Reply-To: <128791@nixpkgs.nixlore.dev>
References: <128791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128791#issuecomment-871623700
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128791` at 0fffa411 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- torchat

  2 packages failed to build:

- onionshare <https://gist.github.com/ba2ffcc283664c99262012c0277b6fc0>
- onionshare-gui <https://gist.github.com/95c18db09424b4374ea209ae14de865b>

  1 package built successfully:

- tor

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128791` at 0fffa411 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- torchat

  2 packages failed to build:

- onionshare <https://gist.github.com/c6c1bf3784127e7837ff108906e93561>
- onionshare-gui <https://gist.github.com/2e80822739fb0066cba60aa8cb3951fa>

  4 packages built successfully:

- bisq-desktop
- tor
- trezor-suite
- whirlpool-gui

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
