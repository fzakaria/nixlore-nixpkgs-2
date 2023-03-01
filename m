From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.numba: Backport support for numpy 1.24.x
Date: Wed, 01 Mar 2023 15:11:36 +0000
Message-ID: <218929.c1450312972@nixpkgs.nixlore.dev>
In-Reply-To: <218929@nixpkgs.nixlore.dev>
References: <218929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218929#issuecomment-1450312972
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 218929` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages marked as broken and skipped:

- intensity-normalization
- python310Packages.bambi
- python310Packages.caffe
- python310Packages.caffeWithCuda
- python310Packages.graspologic
- python310Packages.imgaug
- python310Packages.intensity-normalization
- python310Packages.mask-rcnn
- python310Packages.pygbm
- python310Packages.pywick
- python310Packages.qiskit
- python310Packages.qiskit-machine-learning
- python310Packages.rl-coach
- python310Packages.rlax
- python310Packages.shap

  86 packages failed to build:

- easyocr (python310Packages.easyocr)
- home-assistant-component-tests.environment_canada
- larynx-train (python310Packages.larynx-train)
- napari (python310Packages.napari)
- ome_zarr (python310Packages.ome-zarr)
- pianotrans
- pitivi
- python310Packages.aeppl
- python310Packages.aesara
- python310Packages.aplpy
- python310Packages.arviz
- python310Packages.awkward
- python310Packages.batchgenerators
- python310Packages.boxx
- python310Packages.bpycv
- python310Packages.bsuite
- python310Packages.casa-formats-io
- python310Packages.clifford
- python310Packages.cppe
- python310Packages.dask
- python310Packages.dask-gateway
- python310Packages.dask-glm
- python310Packages.dask-image
- python310Packages.dask-jobqueue
- python310Packages.dask-ml
- python310Packages.dask-mpi
- python310Packages.dask-yarn
- python310Packages.datashader
- python310Packages.devito
- python310Packages.distributed
- python310Packages.dm-sonnet
- python310Packages.dremel3dpy
- python310Packages.env-canada
- python310Packages.fastparquet
- python310Packages.ffcv
- python310Packages.galois
- python310Packages.glymur
- python310Packages.gumath
- python310Packages.handout
- python310Packages.hyppo
- python310Packages.image-match
- python310Packages.imagecorruptions
- python310Packages.imageio
- python310Packages.intake
- python310Packages.intake-parquet
- python310Packages.librosa
- python310Packages.moviepy
- python310Packages.napari-console
- python310Packages.napari-svg
- python310Packages.numbaWithCuda
- python310Packages.phik
- python310Packages.piano-transcription-inference
- python310Packages.pims
- python310Packages.psd-tools
- python310Packages.pyfftw
- python310Packages.pygmo
- python310Packages.pymc
- python310Packages.pymoo
- python310Packages.pynndescent
- python310Packages.pyscf
- python310Packages.pytensor
- python310Packages.pyvista
- python310Packages.runway-python
- python310Packages.scikit-tda
- python310Packages.scikitimage
- python310Packages.sfepy
- python310Packages.slicedimage
- python310Packages.sparse
- python310Packages.spectral-cube
- python310Packages.streamz
- python310Packages.stumpy
- python310Packages.stytra
- python310Packages.sunpy
- python310Packages.tensorflow-datasets
- python310Packages.test-tube
- python310Packages.tifffile
- python310Packages.torchlibrosa
- python310Packages.trackpy
- python310Packages.umap-learn
- python310Packages.uproot
- python310Packages.vector
- python310Packages.xarray-einstats
- python310Packages.zcs
- tartube
- tartube-yt-dlp
- tts

  4 packages built:

- python310Packages.numba
- python310Packages.numba-scipy
- python310Packages.resampy
- python310Packages.timezonefinder

Not very helpful...
