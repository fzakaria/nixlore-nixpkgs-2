From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pymatgen: 2022.0.11 -> 2022.0.12
Date: Sat, 28 Aug 2021 00:02:29 +0000
Message-ID: <135924.c907531434@nixpkgs.nixlore.dev>
In-Reply-To: <135924@nixpkgs.nixlore.dev>
References: <135924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135924#issuecomment-907531434
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135924` at 04ba0fab run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pymatgen-lammps <https://gist.github.com/ba616f0ef2268f406ec3ab095c200157>
- python39Packages.pymatgen-lammps <https://gist.github.com/32c11cdf2258eab5bc3dec0e20111f83>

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

Result of `nixpkgs-review pr 135924` at 04ba0fab run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pymatgen-lammps <https://gist.github.com/c4b8042a01202f8b3095d7eeb477d8ea>
- python39Packages.pymatgen-lammps <https://gist.github.com/4a2e803c604672673be69e9f2f4ea85a>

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
