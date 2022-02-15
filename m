From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.dask: 2022.01.0 -> 2022.02.0, python3Packages.distributed: 2021.12.0 -> 2022.2.0
Date: Tue, 15 Feb 2022 09:40:36 +0000
Message-ID: <160019.c1040058983@nixpkgs.nixlore.dev>
In-Reply-To: <160019@nixpkgs.nixlore.dev>
References: <160019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160019#issuecomment-1040058983
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 160019` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages marked as broken and skipped:

- python310Packages.dask-xgboost
- python39Packages.dask-xgboost
- python39Packages.rl-coach

  40 packages failed to build:

- dvc
- dvc-with-remotes
- python310Packages.aplpy
- python310Packages.asdf
- python310Packages.batchgenerators
- python310Packages.caffe
- python310Packages.dask-image
- python310Packages.env-canada
- python310Packages.glymur
- python310Packages.handout
- python310Packages.image-match
- python310Packages.imagecorruptions
- python310Packages.imageio
- python310Packages.imgaug
- python310Packages.intensity-normalization
- python310Packages.moviepy
- python310Packages.napari
- python310Packages.napari-console
- python310Packages.napari-svg
- python310Packages.pims
- python310Packages.pyregion
- python310Packages.pytest-astropy
- python310Packages.pytest-astropy-header
- python310Packages.reproject
- python310Packages.runway-python
- python310Packages.scikitimage
- python310Packages.scmrepo
- python310Packages.slicedimage
- python310Packages.spectral-cube
- python310Packages.sunpy
- python310Packages.tifffile
- python310Packages.tokenizers
- python310Packages.transformers
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.bpycv
- python39Packages.scmrepo
- python39Packages.spectral-cube
- python39Packages.sunpy
- python39Packages.zcs

  75 packages built:

- home-assistant-component-tests.environment_canada
- intensity-normalization (python39Packages.intensity-normalization)
- napari (python39Packages.napari)
- python310Packages.casa-formats-io
- python310Packages.dask
- python310Packages.dask-gateway
- python310Packages.dask-glm
- python310Packages.dask-jobqueue
- python310Packages.dask-mpi
- python310Packages.datasets
- python310Packages.distributed
- python310Packages.fsspec
- python310Packages.gcsfs
- python310Packages.ibis-framework
- python310Packages.pyfftw
- python310Packages.s3fs
- python310Packages.streamz
- python39Packages.batchgenerators
- python39Packages.boxx
- python39Packages.caffe
- python39Packages.casa-formats-io
- python39Packages.clifford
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
- python39Packages.env-canada
- python39Packages.fastparquet
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.glymur
- python39Packages.handout
- python39Packages.ibis-framework
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imageio
- python39Packages.imgaug
- python39Packages.intake
- python39Packages.intake-parquet
- python39Packages.mask-rcnn
- python39Packages.moviepy
- python39Packages.napari-console
- python39Packages.napari-svg
- python39Packages.pims
- python39Packages.pyfftw
- python39Packages.pyregion
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.qiskit
- python39Packages.qiskit-machine-learning
- python39Packages.reproject
- python39Packages.runway-python
- python39Packages.s3fs
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.spacy-transformers
- python39Packages.sparse
- python39Packages.streamz
- python39Packages.stumpy
- python39Packages.stytra
- python39Packages.tensorflow-datasets
- python39Packages.tensorly
- python39Packages.test-tube
- python39Packages.tifffile
- python39Packages.tokenizers
- python39Packages.transformers
- tartube
- tartube-yt-dlp
- tts
