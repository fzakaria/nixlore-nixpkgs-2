From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ceres-solver: 2.0.0 propagate dependencies
Date: Thu, 15 Jul 2021 13:13:09 +0000
Message-ID: <130268.c880683751@nixpkgs.nixlore.dev>
In-Reply-To: <130268@nixpkgs.nixlore.dev>
References: <130268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130268#issuecomment-880683751
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130268` at 235aeb73 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openmvs <https://gist.github.com/ada82d583afdadf84efcca82be6e6362>

  1 package skipped due to time constraints:

- colmapWithCuda

  2 packages built successfully:

- ceres-solver
- colmap

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
