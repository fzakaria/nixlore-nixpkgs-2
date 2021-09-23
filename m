From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.pymatgen: 2022.0.12 -> 2022.0.14
Date: Thu, 23 Sep 2021 21:25:43 +0000
Message-ID: <139229.c926173374@nixpkgs.nixlore.dev>
In-Reply-To: <139229@nixpkgs.nixlore.dev>
References: <139229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139229#issuecomment-926173374
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 139229` at d2ae0432 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pymatgen-lammps <https://gist.github.com/653854f8928a2e4e9171e795a4263b57>
- python39Packages.pymatgen-lammps <https://gist.github.com/dad4ae0a83c40d19631865ac6c22af33>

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

Result of `nixpkgs-review pr 139229` at d2ae0432 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pymatgen-lammps <https://gist.github.com/8a4c8b527a0ad7abb37ba16db5ae00cb>
- python39Packages.pymatgen-lammps <https://gist.github.com/6f4f7a0a382d677d756c5d6ae5df9ee6>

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
