From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python38Packages.croniter: 0.3.37 -> 1.0.9
Date: Wed, 24 Mar 2021 07:32:48 +0000
Message-ID: <117448.c805573219@nixpkgs.nixlore.dev>
In-Reply-To: <117448@nixpkgs.nixlore.dev>
References: <117448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117448#issuecomment-805573219
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117448` at 7352df86 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- apache-airflow <https://gist.github.com/4a94726dbd1542b7855d24564053eb8f>
- python38Packages.python-miio <https://gist.github.com/81758e9a91fe34c0bc5380bf9a7c8b24>
- python39Packages.python-miio <https://gist.github.com/dc4eee4bd7830e81dc30cb15ae820b85>

  4 packages built successfully:

- python38Packages.croniter
- python38Packages.privacyidea
- python39Packages.croniter
- python39Packages.privacyidea

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 117448` at 7352df86 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- apache-airflow <https://gist.github.com/ee0d9f7166197c1f6c462072119698fc>
- python38Packages.python-miio <https://gist.github.com/254eecd12d8cf48414d18656a8e1d3f5>
- python39Packages.python-miio <https://gist.github.com/3f859e1a70046a7960a2440120e9114f>

  4 packages built successfully:

- python38Packages.croniter
- python38Packages.privacyidea
- python39Packages.croniter
- python39Packages.privacyidea

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
