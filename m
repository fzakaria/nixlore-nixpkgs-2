From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-igraph: 0.9.4 -> 0.9.6
Date: Fri, 11 Jun 2021 12:07:08 +0000
Message-ID: <126588.c859534620@nixpkgs.nixlore.dev>
In-Reply-To: <126588@nixpkgs.nixlore.dev>
References: <126588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126588#issuecomment-859534620
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126588` at fa4172e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- python38Packages.scikit-tda

  15 packages built successfully:

- python38Packages.cozy
- python38Packages.explorerscript
- python38Packages.kmapper
- python38Packages.python-igraph
- python38Packages.skytemple-dtef
- python38Packages.skytemple-files
- python38Packages.skytemple-ssb-debugger
- python39Packages.cozy
- python39Packages.explorerscript
- python39Packages.kmapper
- python39Packages.python-igraph
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files
- python39Packages.skytemple-ssb-debugger
- skytemple

--------

Result of `nixpkgs-review pr 126588` at fa4172e4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages failed to build:

- python39Packages.cozy <https://gist.github.com/a94cdbd5c68fe2311424890882851a33>
- python39Packages.explorerscript <https://gist.github.com/4387c54f4ed7e928ead8d00073b14e8f>
- python39Packages.kmapper <https://gist.github.com/4019ee41998564273ebf56ebf9a70db5>
- python39Packages.python-igraph <https://gist.github.com/8032786e47eb82f65db70e1e1d3bced8>
- python39Packages.skytemple-dtef <https://gist.github.com/c7cb855c9ad047f00c95d11da1f27d5f>
- python39Packages.skytemple-files <https://gist.github.com/d4458d18d46ca2aaf65dce8d82167ff4>
- python39Packages.skytemple-ssb-debugger <https://gist.github.com/b8613b6510a9eadf0e45b88fa2d35592>

  1 package skipped due to time constraints:

- python38Packages.scikit-tda

  8 packages built successfully:

- python38Packages.cozy
- python38Packages.explorerscript
- python38Packages.kmapper
- python38Packages.python-igraph
- python38Packages.skytemple-dtef
- python38Packages.skytemple-files
- python38Packages.skytemple-ssb-debugger
- skytemple

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
