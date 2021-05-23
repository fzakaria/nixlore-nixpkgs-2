From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [21.05] igraph,arpack: correct libblas.dylib's path on darwin, fixing python3Packages.python-igraph
Date: Sun, 23 May 2021 13:40:19 +0000
Message-ID: <124145.c846565048@nixpkgs.nixlore.dev>
In-Reply-To: <124145@nixpkgs.nixlore.dev>
References: <124145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124145#issuecomment-846565048
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124145` at b7e6b86c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- julia
- julia-lts
- julia_10
- octave-jit
- octavePackages.fem-fenics
- octavePackages.vibes
- octavePackages.vrml

  76 packages skipped due to time constraints:

- gama
- julia_15 (julia-stable)
- librsb
- minc_widgets
- octave
- octaveFull
- octavePackages.arduino
- octavePackages.audio
- octavePackages.bim
- octavePackages.bsltl
- ...

  11 packages built successfully:

- arpack
- calculix
- hal-hardware-analyzer
- igraph
- octopus
- python38Packages.cozy
- python38Packages.kmapper
- python38Packages.python-igraph
- python39Packages.cozy
- python39Packages.kmapper
- python39Packages.python-igraph

--------

Result of `nixpkgs-review pr 124145` at b7e6b86c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages marked as broken and skipped:

- julia
- julia-lts
- julia_10
- octave-jit
- openems
- python38Packages.python-csxcad
- python38Packages.python-openems
- python39Packages.python-csxcad
- python39Packages.python-openems

  6 packages skipped due to time constraints:

- gama
- julia_15 (julia-stable)
- librsb
- minc_widgets
- octave
- octavePackages.audio

  11 packages built successfully:

- arpack
- calculix
- hal-hardware-analyzer
- igraph
- python38Packages.cozy
- python38Packages.kmapper
- python38Packages.python-igraph
- python38Packages.scikit-tda
- python39Packages.cozy
- python39Packages.kmapper
- python39Packages.python-igraph
