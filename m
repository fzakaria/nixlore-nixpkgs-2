From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esbuild: 0.12.25 -> 0.12.27
Date: Tue, 14 Sep 2021 07:44:35 +0000
Message-ID: <137757.c918897322@nixpkgs.nixlore.dev>
In-Reply-To: <137757@nixpkgs.nixlore.dev>
References: <137757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137757#issuecomment-918897322
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137757` at 073d9944 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- netlify-cli <https://gist.github.com/c1aa83696cac2578f38d0fdba395baf8>

  3 packages built successfully:

- deltachat-desktop
- esbuild
- vscode-extensions.matklad.rust-analyzer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137757` at 073d9944 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- netlify-cli <https://gist.github.com/8262d075a8f5b72fe2dc085f926eaee9>

  3 packages built successfully:

- deltachat-desktop
- esbuild
- vscode-extensions.matklad.rust-analyzer

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
