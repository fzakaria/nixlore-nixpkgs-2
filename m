From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.12.28 -> 0.13.0
Date: Wed, 22 Sep 2021 21:32:43 +0000
Message-ID: <139006.c925346508@nixpkgs.nixlore.dev>
In-Reply-To: <139006@nixpkgs.nixlore.dev>
References: <139006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139006#issuecomment-925346508
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139006` at 006e3312 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- netlify-cli <https://gist.github.com/f863350798e2c84c848b6291eefd934e>

  3 packages built successfully:

- deltachat-desktop
- esbuild
- vscode-extensions.matklad.rust-analyzer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 139006` at 006e3312 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- netlify-cli <https://gist.github.com/d629beca534d83d22d49f29fef9f984a>

  3 packages built successfully:

- deltachat-desktop
- esbuild
- vscode-extensions.matklad.rust-analyzer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
