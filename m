From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.aioesphomeapi: 9.0.0 -> 9.1.0
Date: Wed, 15 Sep 2021 07:09:31 +0000
Message-ID: <137943.c919758681@nixpkgs.nixlore.dev>
In-Reply-To: <137943@nixpkgs.nixlore.dev>
References: <137943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137943#issuecomment-919758681
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137943` at c29840af run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/ba5f21e7f76f4c01373922d41a712b9c>

  2 packages built successfully:

- python38Packages.aioesphomeapi
- python39Packages.aioesphomeapi

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137943` at c29840af run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- home-assistant <https://gist.github.com/590bd56b3d6c1f07cf99cb8b699582c2>

  2 packages built successfully:

- python38Packages.aioesphomeapi
- python39Packages.aioesphomeapi

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
