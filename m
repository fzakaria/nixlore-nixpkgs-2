From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.datashader: 0.11.1 -> 0.12.0
Date: Mon, 08 Mar 2021 00:36:10 +0000
Message-ID: <115360.c792388403@nixpkgs.nixlore.dev>
In-Reply-To: <115360@nixpkgs.nixlore.dev>
References: <115360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115360#issuecomment-792388403
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115360` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- python38Packages.dask-xgboost
- python38Packages.rl-coach
- python39Packages.dask-xgboost
- python39Packages.rl-coach

  11 packages failed to build and already failed to build on hydra master:

- python38Packages.asdf: log was empty
- python38Packages.clifford: log was empty
- python38Packages.dask-jobqueue: log was empty
- python38Packages.imgaug: log was empty
- python38Packages.sunpy: log was empty
- python39Packages.aplpy: log was empty
- python39Packages.asdf: log was empty
- python39Packages.dask-jobqueue: log was empty
- python39Packages.imgaug: log was empty
- python39Packages.pyregion: log was empty
- python39Packages.spectral-cube: log was empty

50 packages built:

- python38Packages.aplpy
- python38Packages.batchgenerators
- python38Packages.caffe
- python38Packages.dask
- python38Packages.dask-gateway
- python38Packages.dask-glm
- python38Packages.dask-image
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.datashader
- python38Packages.distributed
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.intake
- python38Packages.pims
- python38Packages.pyfftw
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.radio_beam
- python38Packages.reproject
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.sparse
- python38Packages.spectral-cube
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.stytra
- python38Packages.tensorly
- python39Packages.batchgenerators
- python39Packages.caffe
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-glm
- python39Packages.dask-image
- python39Packages.dask-mpi
- python39Packages.distributed
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.radio_beam
- python39Packages.reproject
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.streamz
