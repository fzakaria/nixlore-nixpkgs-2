From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.json5: 0.9.5 -> 0.9.6
Date: Thu, 08 Jul 2021 14:49:32 +0000
Message-ID: <129625.c876504181@nixpkgs.nixlore.dev>
In-Reply-To: <129625@nixpkgs.nixlore.dev>
References: <129625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129625#issuecomment-876504181
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129625` at a67a703f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.graphtage <https://gist.github.com/b7720c3fc9d7ed8381e2d6163dccfbbd>
- python39Packages.graphtage <https://gist.github.com/3fb1ee4abb71799725016f7feaaba431>

  2 packages built successfully:

- python38Packages.json5
- python39Packages.json5

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129625` at f64a183e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.graphtage
- python38Packages.json5
- python39Packages.graphtage
- python39Packages.json5
