From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html-tidy: 5.7.28 -> 5.8.0
Date: Mon, 12 Jul 2021 06:19:43 +0000
Message-ID: <129994.c878004979@nixpkgs.nixlore.dev>
In-Reply-To: <129994@nixpkgs.nixlore.dev>
References: <129994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129994#issuecomment-878004979
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129994` at b2867bc9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- prayer <https://gist.github.com/cdb29d1cf3c866df88c1944cd411a225>

  1 package skipped due to time constraints:

- nixnote2

  5 packages built successfully:

- edbrowse
- html-tidy
- psi-plus
- python38Packages.tidylib
- python39Packages.tidylib

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129994` at b2867bc9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- prayer <https://gist.github.com/04a0c274ecbc0086646768fb18d54828>

  9 packages built successfully:

- edbrowse
- html-tidy
- mailcore2
- nixnote2
- php74Extensions.tidy
- php80Extensions.tidy
- psi-plus
- python38Packages.tidylib
- python39Packages.tidylib

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
