From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smbprotocol: 1.5.1 -> 1.6.1
Date: Thu, 12 Aug 2021 11:15:30 +0000
Message-ID: <131880.c897553396@nixpkgs.nixlore.dev>
In-Reply-To: <131880@nixpkgs.nixlore.dev>
References: <131880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131880#issuecomment-897553396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 131880` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages marked as broken and skipped:

- python38Packages.clifford
- python38Packages.dask-jobqueue
- python38Packages.dask-xgboost
- python38Packages.rl-coach
- python39Packages.clifford
- python39Packages.dask-jobqueue
- python39Packages.dask-xgboost
- python39Packages.rl-coach

  22 packages failed to build and already failed to build on hydra master:

- python38Packages.aplpy: log was empty
- python38Packages.asdf: log was empty
- python38Packages.gcsfs: log was empty
- python38Packages.pyregion: log was empty
- python38Packages.pytest-astropy: log was empty
- python38Packages.reproject: log was empty
- python38Packages.spacy-transformers: log was empty
- python38Packages.spectral-cube: log was empty
- python38Packages.sunpy: log was empty
- python38Packages.tokenizers: log was empty
- python38Packages.transformers: log was empty
- python39Packages.aplpy: log was empty
- python39Packages.asdf: log was empty
- python39Packages.gcsfs: log was empty
- python39Packages.pyregion: log was empty
- python39Packages.pytest-astropy: log was empty
- python39Packages.reproject: log was empty
- python39Packages.spacy-transformers: log was empty
- python39Packages.spectral-cube: log was empty
- python39Packages.sunpy: log was empty
- python39Packages.tokenizers: log was empty
- python39Packages.transformers: log was empty

  1 package failed to build and are new build failure:

- python38Packages.stumpy: log was empty

61 packages built:

- python38Packages.batchgenerators
- python38Packages.caffe
- python38Packages.dask
- python38Packages.dask-gateway
- python38Packages.dask-glm
- python38Packages.dask-image
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.datasets
- python38Packages.datashader
- python38Packages.distributed
- python38Packages.fastparquet
- python38Packages.fsspec
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.imgaug
- python38Packages.intake
- python38Packages.mask-rcnn
- python38Packages.pims
- python38Packages.pyfftw
- python38Packages.pytest-astropy-header
- python38Packages.s3fs
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.smbprotocol
- python38Packages.sparse
- python38Packages.streamz
- python38Packages.stytra
- python38Packages.tensorly
- python39Packages.batchgenerators
- python39Packages.caffe
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-glm
- python39Packages.dask-image
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.datasets
- python39Packages.datashader
- python39Packages.distributed
- python39Packages.fastparquet
- python39Packages.fsspec
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imgaug
- python39Packages.intake
- python39Packages.mask-rcnn
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pytest-astropy-header
- python39Packages.s3fs
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.smbprotocol
- python39Packages.sparse
- python39Packages.streamz
- python39Packages.stumpy
- python39Packages.stytra
- python39Packages.tensorly
