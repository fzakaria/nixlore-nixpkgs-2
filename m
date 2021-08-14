From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.jupyterlab: 3.0.16 -> 3.1.6
Date: Sat, 14 Aug 2021 13:29:45 +0000
Message-ID: <133854.c898894892@nixpkgs.nixlore.dev>
In-Reply-To: <133854@nixpkgs.nixlore.dev>
References: <133854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133854#issuecomment-898894892
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133854` at 6a1d4d2b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.jupyterlab <https://gist.github.com/5af67d97e876d3c1fe3b6456e26553c3>
- python38Packages.jupytext <https://gist.github.com/54757b4866c03c1667520a37e6586b0a>
- python39Packages.jupyterlab <https://gist.github.com/2095670c2eb378771f2629cb213395ed>
- python39Packages.jupytext <https://gist.github.com/43d3300ea43a75b02f157d96a0b4e7c4>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 133854` at 6a1d4d2b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.jupyterlab <https://gist.github.com/485ef265b6e5308f5cbb139314f8731e>
- python38Packages.jupytext <https://gist.github.com/be5017cd4c66f8f513190cd823f894be>
- python39Packages.jupyterlab <https://gist.github.com/d7817d0395dee64ead998787422f6a54>
- python39Packages.jupytext <https://gist.github.com/dc5312a6d5dd68598642fdf32e196900>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
