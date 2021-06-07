From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all Jetbrains products: update to latest version
Date: Mon, 07 Jun 2021 00:07:05 +0000
Message-ID: <126014.c855486652@nixpkgs.nixlore.dev>
In-Reply-To: <126014@nixpkgs.nixlore.dev>
References: <126014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126014#issuecomment-855486652
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126014` at a887b48e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build:

- jetbrains.mps <https://gist.github.com/de462ffb32cd7532e260f1d478c44ed4>
- jetbrains.phpstorm <https://gist.github.com/3b089cce08854967829ec5e7bfd11f7e>
- jetbrains.pycharm-community <https://gist.github.com/1570d7f59e142c982a877cf87e9d7bbe>
- jetbrains.pycharm-professional <https://gist.github.com/ed5c54ec86dfabee25004673355d36f3>
- jetbrains.ruby-mine <https://gist.github.com/9bdfae1290b67e812b675777c307a2f0>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
