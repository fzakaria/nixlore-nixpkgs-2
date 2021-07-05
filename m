From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.hap-python: 3.5.0 -> 3.5.1
Date: Mon, 05 Jul 2021 07:35:12 +0000
Message-ID: <129300.c873877934@nixpkgs.nixlore.dev>
In-Reply-To: <129300@nixpkgs.nixlore.dev>
References: <129300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129300#issuecomment-873877934
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129300` at bd045d66 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- home-assistant <https://gist.github.com/9671f0d22226c799bb7d169dabd3de52>
- python38Packages.hap-python <https://gist.github.com/83687350f3dbfc2a7aab290aac40f58b>
- python39Packages.hap-python <https://gist.github.com/207ce02a54ecb8884413b6168be7003b>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129300` at bd045d66 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- home-assistant <https://gist.github.com/395f274e6c26f8f28b7bd388fb39abb3>
- python38Packages.hap-python <https://gist.github.com/5280f44327a2e1602c1a7be9e36c1c74>
- python39Packages.hap-python <https://gist.github.com/f2be33bf90d572190f7c9f003c9f92a8>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
