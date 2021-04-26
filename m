From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbt: 1.5.0 -> 1.5.1
Date: Mon, 26 Apr 2021 04:40:54 +0000
Message-ID: <120690.c826495486@nixpkgs.nixlore.dev>
In-Reply-To: <120690@nixpkgs.nixlore.dev>
References: <120690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120690#issuecomment-826495486
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120690` at eb52df24 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- sbt-with-scala-native <https://gist.github.com/098b8b5f40d19873b2ea06559d1c1c17>

  1 package built successfully:

- sbt (simpleBuildTool)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 120690` at eb52df24 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- sbt (simpleBuildTool)
- sbt-with-scala-native
