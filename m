From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] sbt: 1.5.1 -> 1.5.3
Date: Tue, 08 Jun 2021 19:37:58 +0000
Message-ID: <126237.c857053924@nixpkgs.nixlore.dev>
In-Reply-To: <126237@nixpkgs.nixlore.dev>
References: <126237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126237#issuecomment-857053924
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126237` at 3b8a94b6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sbt-with-scala-native <https://gist.github.com/3e0a3970b13d56cff9cd40cfc062f4e9>

  1 package built successfully:

- sbt (simpleBuildTool)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126237` at 3b8a94b6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sbt (simpleBuildTool)
- sbt-with-scala-native
