From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cimg: 2.9.8 -> 2.9.9
Date: Fri, 15 Oct 2021 23:12:53 +0000
Message-ID: <141790.c944799894@nixpkgs.nixlore.dev>
In-Reply-To: <141790@nixpkgs.nixlore.dev>
References: <141790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141790#issuecomment-944799894
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 141790` at 48b8604b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- openroad <https://gist.github.com/e8aa98a6969d05a3f78a7c8511716789>

  3 packages built successfully:

- cimg
- phash
- wxcam

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 141790` at 48b8604b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages built successfully:

- cimg
- openroad
- phash
- wxcam
