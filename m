From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.mautrix: 0.8.17 -> 0.9.2
Date: Thu, 20 May 2021 03:18:50 +0000
Message-ID: <123761.c844653901@nixpkgs.nixlore.dev>
In-Reply-To: <123761@nixpkgs.nixlore.dev>
References: <123761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123761#issuecomment-844653901
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123761` at 010a58fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mautrix-signal <https://gist.github.com/d6794981ec56222ff7a0ae0a0964f1d2>
- mautrix-telegram <https://gist.github.com/9f18dcbf6090e911e3c34d6445b79a4c>

  3 packages built successfully:

- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python39Packages.mautrix (python39Packages.mautrix-appservice)
- tests.trivial

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 123761` at 010a58fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- mautrix-signal <https://gist.github.com/6948a06da8e8c6a63820d251a0e034f8>
- mautrix-telegram <https://gist.github.com/51f6c1f7f621b7191f94d2018cde0356>

  2 packages built successfully:

- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python39Packages.mautrix (python39Packages.mautrix-appservice)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
