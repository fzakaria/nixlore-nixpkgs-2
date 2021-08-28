From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.qcelemental: 0.21.0 -> 0.22.0
Date: Sat, 28 Aug 2021 14:26:22 +0000
Message-ID: <136034.c907633746@nixpkgs.nixlore.dev>
In-Reply-To: <136034@nixpkgs.nixlore.dev>
References: <136034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136034#issuecomment-907633746
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 136034` at b0d63741 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.qcelemental <https://gist.github.com/3cc5a955458a485d65715061db0f24cd>
- python39Packages.qcelemental <https://gist.github.com/8d85e02daf3e7532813b4cd96fc49665>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 136034` at b0d63741 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- python38Packages.qcelemental
- python38Packages.qcengine
- python39Packages.qcelemental
- python39Packages.qcengine
