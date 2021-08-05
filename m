From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.timescaledb: 2.3.1 -> 2.4.0
Date: Thu, 05 Aug 2021 04:17:53 +0000
Message-ID: <132723.c893151682@nixpkgs.nixlore.dev>
In-Reply-To: <132723@nixpkgs.nixlore.dev>
References: <132723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132723#issuecomment-893151682
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132723` at 0a06850b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- postgresql11Packages.timescaledb <https://gist.github.com/d3111bf5efb56d4e55ccd36a830f7876>

  2 packages built successfully:

- postgresql12Packages.timescaledb
- postgresqlPackages.timescaledb (postgresql13Packages.timescaledb)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132723` at 0a06850b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- postgresql11Packages.timescaledb <https://gist.github.com/63738b4f1640a6c8577adb7d45f84e79>

  2 packages built successfully:

- postgresql12Packages.timescaledb
- postgresqlPackages.timescaledb (postgresql13Packages.timescaledb)

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
