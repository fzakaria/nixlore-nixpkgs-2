From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pytools: 2021.2.7 -> 2021.2.8
Date: Mon, 23 Aug 2021 19:24:47 +0000
Message-ID: <135391.c904057345@nixpkgs.nixlore.dev>
In-Reply-To: <135391@nixpkgs.nixlore.dev>
References: <135391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135391#issuecomment-904057345
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135391` at 1bdde2bf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.pycuda
- python39Packages.pycuda

  16 packages failed to build:

- python38Packages.cgen <https://gist.github.com/8e28cd2d308d6575186f2fdf24b1f137>
- python38Packages.genpy <https://gist.github.com/549c0781dec98edd404dacb720cc9823>
- python38Packages.loo-py <https://gist.github.com/6f5de354d0af3489b6ac51aee8aaa64f>
- python38Packages.pymbolic <https://gist.github.com/df8740a2fbfb460c3567c5b353b7ecff>
- python38Packages.pyopencl <https://gist.github.com/770c5a4bb5da5dea863f3b2711b0637a>
- python38Packages.pytools <https://gist.github.com/e4683330c0a67e15aba345a4b1dbb304>
- python38Packages.reikna <https://gist.github.com/97e3eedf58737ae0f5b1327491227c17>
- python38Packages.sasmodels <https://gist.github.com/6984b32f405630bc7b4b23837b4e3955>
- python39Packages.cgen <https://gist.github.com/7b316c316fcaaa3b03ad94e5596b2353>
- python39Packages.genpy <https://gist.github.com/b43b5ba0b7251cf0eff21097e6b44f7b>
- python39Packages.loo-py <https://gist.github.com/1c77eaa1c824107187b387ad58621f23>
- python39Packages.pymbolic <https://gist.github.com/2abe9fd0da101686d2fd9708e998afbb>
- python39Packages.pyopencl <https://gist.github.com/9aa797c8ae563ad6767cde46321feefc>
- python39Packages.pytools <https://gist.github.com/8c143cc03523e6d5e3d9098a4835e022>
- python39Packages.reikna <https://gist.github.com/8bc1c6fdca5b5766bd23aa4b78bc778d>
- python39Packages.sasmodels <https://gist.github.com/77edb341c54bce17bbdf422339bff385>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135391` at 1bdde2bf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages skipped due to time constraints:

- python38Packages.pycuda
- python39Packages.pycuda
- xpraWithNvenc

  16 packages built successfully:

- python38Packages.cgen
- python38Packages.genpy
- python38Packages.loo-py
- python38Packages.pymbolic
- python38Packages.pyopencl
- python38Packages.pytools
- python38Packages.reikna
- python38Packages.sasmodels
- python39Packages.cgen
- python39Packages.genpy
- python39Packages.loo-py
- python39Packages.pymbolic
- python39Packages.pyopencl
- python39Packages.pytools
- python39Packages.reikna
- python39Packages.sasmodels
