From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt: 1.5.1 -> 1.5.3
Date: Tue, 01 Jun 2021 17:24:33 +0000
Message-ID: <125251.c852303786@nixpkgs.nixlore.dev>
In-Reply-To: <125251@nixpkgs.nixlore.dev>
References: <125251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125251#issuecomment-852303786
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125251` at 7c742935 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sbt-with-scala-native <https://gist.github.com/8b0e5f64b332cbad2d1f107264ab045e>

  1 package built successfully:

- sbt (simpleBuildTool)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125251` at 7c742935 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sbt (simpleBuildTool)
- sbt-with-scala-native
