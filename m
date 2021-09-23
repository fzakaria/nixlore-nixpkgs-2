From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.mlt: 7.8.0 -> 7.12.0
Date: Thu, 23 Sep 2021 08:46:01 +0000
Message-ID: <139113.c925617385@nixpkgs.nixlore.dev>
In-Reply-To: <139113@nixpkgs.nixlore.dev>
References: <139113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139113#issuecomment-925617385
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139113` at cdfdfa6e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- flowblade <https://gist.github.com/c18d6671377950c310789c1c66a48d0c>
- mlt <https://gist.github.com/cb9278c08a916f38623210b6b6eaa2d0>
- python38Packages.mlt <https://gist.github.com/90423bd9db5b844e9024be8ff4fca4c1>
- python39Packages.mlt <https://gist.github.com/898cb1668568b0d9fc280c01322a94db>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139113` at cdfdfa6e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- flowblade <https://gist.github.com/ab1faa72ecd0045e07a45aedb0a173d6>
- mlt <https://gist.github.com/120a8ca319409bbe2d1b5bfcaf2a0d80>
- python38Packages.mlt <https://gist.github.com/7defeb9988f949f4144b3fa84dee1aed>
- python39Packages.mlt <https://gist.github.com/b89b741fcf04e7b6350dc5f869e6b4b1>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
