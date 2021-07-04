From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pytest-rerunfailures: 9.1.1 -> 10.1
Date: Sun, 04 Jul 2021 01:14:00 +0000
Message-ID: <129179.c873495156@nixpkgs.nixlore.dev>
In-Reply-To: <129179@nixpkgs.nixlore.dev>
References: <129179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129179#issuecomment-873495156
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129179` at 47cd2dc7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- opsdroid <https://gist.github.com/38741af072ad07f6ef214ddea3c21cbd>
- pepper <https://gist.github.com/40f5c91ea0d6a33373ebc2d57b69cbf7>
- python38Packages.dask-jobqueue <https://gist.github.com/b7e36340347926927dedd9e1b00eb0a1>
- python38Packages.dask-xgboost <https://gist.github.com/1316a116e97962a711234af5b75b3b8e>
- python38Packages.ibm-watson <https://gist.github.com/dba91ecd98065e29fc711398a73eb7d9>
- python38Packages.rl-coach <https://gist.github.com/e2d5b09eec2b7b7b12e2ff3ff7182329>
- python39Packages.dask-jobqueue <https://gist.github.com/acefdb368b32076a1a3c3545e268c5eb>
- python39Packages.dask-xgboost <https://gist.github.com/e6ed21910dff56fdbf616a78fa305844>
- python39Packages.ibm-watson <https://gist.github.com/c18d44491b92011833aa3c8145b9e5f3>
- python39Packages.rl-coach <https://gist.github.com/c10c00604b4d395b9e4473f47b751bdd>

  14 packages skipped due to time constraints:

- home-assistant
- nixos-install-tools
- python38Packages.caffe
- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.dask-ml
- python38Packages.datashader
- python38Packages.spectral-cube
- python38Packages.streamz
- python38Packages.stumpy
- ...

  52 packages built successfully:

- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.batchgenerators
- python38Packages.dask
- python38Packages.dask-gateway
- python38Packages.dask-image
- python38Packages.dask-mpi
- python38Packages.distributed
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.imgaug
- python38Packages.intake
- python38Packages.mask-rcnn
- python38Packages.pims
- python38Packages.pyfftw
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytest-rerunfailures
- python38Packages.reproject
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.sparse
- python38Packages.stytra
- python38Packages.sunpy
- python38Packages.tensorly
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-image
- python39Packages.dask-mpi
- python39Packages.distributed
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imgaug
- python39Packages.mask-rcnn
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.pytest-rerunfailures
- python39Packages.reproject
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.streamz
- python39Packages.sunpy
- xonsh

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
