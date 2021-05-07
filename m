From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.monty: add missing pydanctic and tqdm dependencies
Date: Fri, 07 May 2021 20:53:47 +0000
Message-ID: <122097.c834772680@nixpkgs.nixlore.dev>
In-Reply-To: <122097@nixpkgs.nixlore.dev>
References: <122097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122097#issuecomment-834772680
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122097` at 3f508d85 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- python38Packages.dftfit
- python38Packages.lammps-cython
- python38Packages.pymatgen-lammps
- python39Packages.lammps-cython
- python39Packages.pymatgen-lammps

  2 packages failed to build:

- python38Packages.sumo <https://gist.github.com/fb4f06c66cf36a2c3fc86dca1e404e9c>
- python39Packages.sumo <https://gist.github.com/7191422b9f2897251fe09485d9adedcf>

  4 packages built successfully:

- python38Packages.monty
- python38Packages.pymatgen
- python39Packages.monty
- python39Packages.pymatgen

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122097` at 3f508d85 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- python38Packages.dftfit
- python38Packages.lammps-cython
- python38Packages.pymatgen-lammps
- python39Packages.lammps-cython
- python39Packages.pymatgen-lammps

  2 packages failed to build:

- python38Packages.sumo <https://gist.github.com/1d06b5e7250ad42a85984d24e13213d5>
- python39Packages.sumo <https://gist.github.com/3dcbdf8a3ede5f0fd53269b3bedd71b0>

  4 packages built successfully:

- python38Packages.monty
- python38Packages.pymatgen
- python39Packages.monty
- python39Packages.pymatgen

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
