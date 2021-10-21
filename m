From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smbprotocol: 1.7.0 -> 1.8.0
Date: Thu, 21 Oct 2021 19:21:09 +0000
Message-ID: <142487.c948929803@nixpkgs.nixlore.dev>
In-Reply-To: <142487@nixpkgs.nixlore.dev>
References: <142487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142487#issuecomment-948929803
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 142487` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- python38Packages.dask-xgboost
- python38Packages.rl-coach
- python39Packages.dask-xgboost
- python39Packages.rl-coach

  6 packages failed to build and are new build failures:

- python38Packages.intensity-normalization: log was empty
- python38Packages.stumpy: log was empty
- python39Packages.clifford: log was empty
- python39Packages.sparse: log was empty
- python39Packages.stumpy: log was empty
- python39Packages.tensorly: log was empty

84 packages built:

- intensity-normalization (python39Packages.intensity-normalization)
- python38Packages.aplpy
- python38Packages.asdf
- python38Packages.batchgenerators
- python38Packages.caffe
- python38Packages.clifford
- python38Packages.dask
- python38Packages.dask-gateway
- python38Packages.dask-glm
- python38Packages.dask-image
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.datasets
- python38Packages.datashader
- python38Packages.distributed
- python38Packages.fastparquet
- python38Packages.fsspec
- python38Packages.gcsfs
- python38Packages.glymur
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.imgaug
- python38Packages.intake
- python38Packages.intake-parquet
- python38Packages.pims
- python38Packages.pyfftw
- python38Packages.pyregion
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.reproject
- python38Packages.s3fs
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.smbprotocol
- python38Packages.spacy-transformers
- python38Packages.sparse
- python38Packages.spectral-cube
- python38Packages.streamz
- python38Packages.stytra
- python38Packages.sunpy
- python38Packages.tensorly
- python38Packages.tokenizers
- python38Packages.transformers
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.caffe
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-glm
- python39Packages.dask-image
- python39Packages.dask-jobqueue
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.datasets
- python39Packages.datashader
- python39Packages.distributed
- python39Packages.fastparquet
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.glymur
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imgaug
- python39Packages.intake
- python39Packages.intake-parquet
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.reproject
- python39Packages.s3fs
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.smbprotocol
- python39Packages.spacy-transformers
- python39Packages.spectral-cube
- python39Packages.streamz
- python39Packages.stytra
- python39Packages.sunpy
- python39Packages.tokenizers
- python39Packages.transformers
