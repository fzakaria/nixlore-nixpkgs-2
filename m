From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bmake: 20210420 -> 20210621
Date: Fri, 25 Jun 2021 18:19:50 +0000
Message-ID: <128118.c868750095@nixpkgs.nixlore.dev>
In-Reply-To: <128118@nixpkgs.nixlore.dev>
References: <128118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128118#issuecomment-868750095
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 128118` at 82b64195 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- bozohttpd <https://gist.github.com/cd2f0b694d6ee38cf5f8eae2e3f8d444>

  5 packages built successfully:

- bmake
- bozohttpd-minimal
- hikari
- kgt
- libfsm

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 128118` at 82b64195 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- bmake
- bozohttpd
- bozohttpd-minimal
- hikari
- kgt
- libfsm
