From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.dask: fix sandboxed builds
Date: Sat, 24 Apr 2021 05:20:53 +0000
Message-ID: <120310.c826037285@nixpkgs.nixlore.dev>
In-Reply-To: <120310@nixpkgs.nixlore.dev>
References: <120310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120310#issuecomment-826037285
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 120310` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- python38Packages.clifford
- python38Packages.dask-jobqueue
- python38Packages.dask-xgboost
- python38Packages.rl-coach
- python39Packages.dask-jobqueue
- python39Packages.dask-xgboost
- python39Packages.rl-coach

  4 packages failed to build and already failed to build on hydra master:

- python38Packages.imgaug: log was empty
- python38Packages.mask-rcnn: log was empty
- python39Packages.imgaug: log was empty
- python39Packages.mask-rcnn: log was empty

  1 package failed to build and are new build failure:

- python39Packages.streamz: log was empty

57 packages built:

- python38Packages.aplpy
- python38Packages.asdf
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
- python38Packages.sunpy
- python38Packages.tensorly
- python39Packages.aplpy
- python39Packages.asdf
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
- python39Packages.intake
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.radio_beam
- python39Packages.reproject
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.spectral-cube
- python39Packages.sunpy
