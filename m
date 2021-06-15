From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt: 1.5.3 -> 1.5.4
Date: Tue, 15 Jun 2021 05:06:28 +0000
Message-ID: <126908.c861172775@nixpkgs.nixlore.dev>
In-Reply-To: <126908@nixpkgs.nixlore.dev>
References: <126908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126908#issuecomment-861172775
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126908` at 43d18553 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sbt-with-scala-native <https://gist.github.com/762069546f3c5ea04bfcaa26e8e3dee9>

  1 package built successfully:

- sbt (simpleBuildTool)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 126908` at 43d18553 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sbt (simpleBuildTool)
- sbt-with-scala-native
