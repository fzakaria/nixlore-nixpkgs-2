From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strace: remove strace-graph stuff
Date: Wed, 15 Sep 2021 19:00:01 +0000
Message-ID: <138035.c920297187@nixpkgs.nixlore.dev>
In-Reply-To: <138035@nixpkgs.nixlore.dev>
References: <138035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138035#issuecomment-920297187
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 138035` at ea1775ee run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gcl_2_6_13_pre <https://gist.github.com/4e067bea4584318d5f823218da4c860d>

  1 package skipped due to time constraints:

- timedoctor

  3 packages built successfully:

- libabigail
- strace
- tests.trivial

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 138035` at ea1775ee run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- gcl_2_6_13_pre
- libabigail
- strace
