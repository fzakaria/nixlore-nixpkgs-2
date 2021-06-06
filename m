From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bmake.passthru.setupHook: set some defaults
Date: Sun, 06 Jun 2021 18:57:55 +0000
Message-ID: <125990.c855445412@nixpkgs.nixlore.dev>
In-Reply-To: <125990@nixpkgs.nixlore.dev>
References: <125990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125990#issuecomment-855445412
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125990` at cfd2b339 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- bozohttpd <https://gist.github.com/5aa89f38f6cc0d8b733889372067de22>

  5 packages built successfully:

- bmake
- bozohttpd-minimal
- hikari
- kgt
- libfsm

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125990` at cfd2b339 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- bmake
- bozohttpd
- bozohttpd-minimal
- hikari
- kgt
- libfsm
