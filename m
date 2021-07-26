From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-analyzer: 2021-07-12 -> 2021-07-26
Date: Mon, 26 Jul 2021 09:26:54 +0000
Message-ID: <131502.c886536233@nixpkgs.nixlore.dev>
In-Reply-To: <131502@nixpkgs.nixlore.dev>
References: <131502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131502#issuecomment-886536233
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 131502` at 811238cf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vscode-extensions.matklad.rust-analyzer <https://gist.github.com/aa5e9465cc2aabb19494cb33d9b28ff8>

  2 packages built successfully:

- rust-analyzer
- rust-analyzer-unwrapped

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 131502` at 811238cf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- vscode-extensions.matklad.rust-analyzer <https://gist.github.com/2fd5a793275a8fc2d77bf1bb15786f07>

  2 packages built successfully:

- rust-analyzer
- rust-analyzer-unwrapped

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
