From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosquitto: 2.0.10 -> 2.0.11
Date: Thu, 05 Aug 2021 01:44:32 +0000
Message-ID: <132700.c893098098@nixpkgs.nixlore.dev>
In-Reply-To: <132700@nixpkgs.nixlore.dev>
References: <132700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132700#issuecomment-893098098
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132700` at 4eee4dbd run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- domoticz <https://gist.github.com/a4350b70528da146ccfc547a2b37b501>

  3 packages built successfully:

- collectd
- collectd-data
- mosquitto

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132700` at 4eee4dbd run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- domoticz <https://gist.github.com/8dff3e9277763e5ff11243315435c609>

  3 packages built successfully:

- collectd
- collectd-data
- mosquitto

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
