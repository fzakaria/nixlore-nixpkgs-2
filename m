From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.aws-lambda-builders: 1.6.0 -> 1.7.0
Date: Fri, 10 Sep 2021 04:39:29 +0000
Message-ID: <137242.c916625666@nixpkgs.nixlore.dev>
In-Reply-To: <137242@nixpkgs.nixlore.dev>
References: <137242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137242#issuecomment-916625666
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137242` at a39c70e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- aws-sam-cli <https://gist.github.com/2ab98ceb5bbf94e53ab1252507074a26>

  2 packages built successfully:

- python38Packages.aws-lambda-builders
- python39Packages.aws-lambda-builders

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137242` at a39c70e4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- aws-sam-cli <https://gist.github.com/f901bbcf5023e3141032dfb93d611b79>

  2 packages built successfully:

- python38Packages.aws-lambda-builders
- python39Packages.aws-lambda-builders

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
