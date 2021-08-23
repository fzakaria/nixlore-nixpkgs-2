From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pymatgen: 2022.0.8 -> 2022.0.11
Date: Mon, 23 Aug 2021 08:01:20 +0000
Message-ID: <135381.c903533133@nixpkgs.nixlore.dev>
In-Reply-To: <135381@nixpkgs.nixlore.dev>
References: <135381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135381#issuecomment-903533133
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135381` at c8f0e5a7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pymatgen-lammps <https://gist.github.com/5c5c5e5f9a10f721d51b401d6d5da442>
- python39Packages.pymatgen-lammps <https://gist.github.com/3ae0eec666c8d1641fd20dd5a7394c47>

  2 packages skipped due to time constraints:

- python38Packages.sumo
- python39Packages.sumo

  4 packages built successfully:

- python38Packages.castepxbin
- python38Packages.pymatgen
- python39Packages.castepxbin
- python39Packages.pymatgen

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135381` at c8f0e5a7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pymatgen-lammps <https://gist.github.com/4a1029f4d9cd3d7c1957901a71e4952b>
- python39Packages.pymatgen-lammps <https://gist.github.com/ccd2251d3a9407827ec4f5248327c6a5>

  2 packages skipped due to time constraints:

- python38Packages.sumo
- python39Packages.sumo

  4 packages built successfully:

- python38Packages.castepxbin
- python38Packages.pymatgen
- python39Packages.castepxbin
- python39Packages.pymatgen

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
