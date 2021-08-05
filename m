From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt: 1.5.4 -> 1.5.5
Date: Thu, 05 Aug 2021 04:22:58 +0000
Message-ID: <132728.c893153688@nixpkgs.nixlore.dev>
In-Reply-To: <132728@nixpkgs.nixlore.dev>
References: <132728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132728#issuecomment-893153688
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132728` at a752a1c8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sbt-with-scala-native <https://gist.github.com/e34c9fec93c3a969e6ea67ee68bc9b63>

  1 package built successfully:

- sbt (simpleBuildTool)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132728` at a752a1c8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sbt (simpleBuildTool)
- sbt-with-scala-native
