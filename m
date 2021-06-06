From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.fileutils: 0.5.3 -> 0.6.3
Date: Sun, 06 Jun 2021 01:08:03 +0000
Message-ID: <125879.c855318986@nixpkgs.nixlore.dev>
In-Reply-To: <125879@nixpkgs.nixlore.dev>
References: <125879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125879#issuecomment-855318986
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125879` at aa4b66ba run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- virt-top <https://gist.github.com/01ec84a87a51d6109e8accfa7aefee69>

  8 packages built successfully:

- diffoscope
- libbap
- libguestfs
- python38Packages.bap
- python38Packages.guestfs
- python39Packages.bap
- python39Packages.guestfs
- vagrant

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 125879` at aa4b66ba run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- virt-top <https://gist.github.com/aa5a538069b562619fa0aa1328fb2db9>

  7 packages built successfully:

- libbap
- libguestfs
- python38Packages.bap
- python38Packages.guestfs
- python39Packages.bap
- python39Packages.guestfs
- vagrant

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
