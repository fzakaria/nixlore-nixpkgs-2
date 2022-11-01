From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] google-cloud-cpp: 1.38.0 -> 2.4.0
Date: Tue, 01 Nov 2022 18:51:20 +0000
Message-ID: <198469.c1298964520@nixpkgs.nixlore.dev>
In-Reply-To: <198469@nixpkgs.nixlore.dev>
References: <198469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198469#issuecomment-1298964520
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 198469` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  11 packages marked as broken and skipped:

- intensity-normalization
- python310Packages.caffe
- python310Packages.caffeWithCuda
- python310Packages.imgaug
- python310Packages.intensity-normalization
- python310Packages.mask-rcnn
- python310Packages.rl-coach
- python39Packages.imgaug
- python39Packages.intensity-normalization
- python39Packages.mask-rcnn
- python39Packages.rl-coach

  26 packages failed to build:

- parquet-tools
- python310Packages.dask-glm
- python310Packages.dask-ml
- python310Packages.dask-yarn
- python310Packages.devito
- python310Packages.dm-sonnet
- python310Packages.ibis-framework
- python310Packages.qiskit
- python310Packages.qiskit-machine-learning
- python310Packages.rlax
- python310Packages.spacy-transformers
- python310Packages.sunpy
- python310Packages.tensorflow-datasets
- python39Packages.dask-glm
- python39Packages.dask-ml
- python39Packages.dask-yarn
- python39Packages.devito
- python39Packages.dm-sonnet
- python39Packages.ibis-framework
- python39Packages.qiskit
- python39Packages.qiskit-machine-learning
- python39Packages.rlax
- python39Packages.spacy-transformers
- python39Packages.sunpy
- python39Packages.tensorflow-datasets
- streamlit

  127 packages built:

- arrow-cpp
- arrow-glib
- databricks-sql-cli
- google-cloud-cpp
- home-assistant-component-tests.environment_canada
- napari (python310Packages.napari)
- openai (python310Packages.openai)
- openai-whisper (python310Packages.openai-whisper)
- python310Packages.apache-beam
- python310Packages.aplpy
- python310Packages.batchgenerators
- python310Packages.boxx
- python310Packages.bpycv
- python310Packages.bsuite
- python310Packages.casa-formats-io
- python310Packages.clifford
- python310Packages.dalle-mini
- python310Packages.dask
- python310Packages.dask-gateway
- python310Packages.dask-image
- python310Packages.dask-jobqueue
- python310Packages.dask-mpi
- python310Packages.databricks-sql-connector
- python310Packages.datafusion
- python310Packages.datasets
- python310Packages.datashader
- python310Packages.db-dtypes
- python310Packages.distributed
- python310Packages.dremel3dpy
- python310Packages.env-canada
- python310Packages.glymur
- python310Packages.google-cloud-bigquery
- python310Packages.handout
- python310Packages.image-match
- python310Packages.imagecorruptions
- python310Packages.imageio
- python310Packages.intake
- python310Packages.intake-parquet
- python310Packages.moviepy
- python310Packages.napari-console
- python310Packages.napari-svg
- python310Packages.pandas-stubs
- python310Packages.pims
- python310Packages.psd-tools
- python310Packages.pyarrow
- python310Packages.pyfftw
- python310Packages.recordlinkage
- python310Packages.runway-python
- python310Packages.scikitimage
- python310Packages.shap
- python310Packages.slicedimage
- python310Packages.sparse
- python310Packages.spectral-cube
- python310Packages.stanza
- python310Packages.streamz
- python310Packages.stumpy
- python310Packages.stytra
- python310Packages.tensorly
- python310Packages.test-tube
- python310Packages.tifffile
- python310Packages.tokenizers
- python310Packages.transformers
- python310Packages.vqgan-jax
- python310Packages.zcs
- python39Packages.apache-beam
- python39Packages.aplpy
- python39Packages.batchgenerators
- python39Packages.boxx
- python39Packages.bpycv
- python39Packages.bsuite
- python39Packages.caffe
- python39Packages.caffeWithCuda
- python39Packages.casa-formats-io
- python39Packages.clifford
- python39Packages.dalle-mini
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-image
- python39Packages.dask-jobqueue
- python39Packages.dask-mpi
- python39Packages.databricks-sql-connector
- python39Packages.datafusion
- python39Packages.datasets
- python39Packages.datashader
- python39Packages.db-dtypes
- python39Packages.distributed
- python39Packages.dremel3dpy
- python39Packages.env-canada
- python39Packages.glymur
- python39Packages.google-cloud-bigquery
- python39Packages.handout
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imageio
- python39Packages.intake
- python39Packages.intake-parquet
- python39Packages.moviepy
- python39Packages.napari
- python39Packages.napari-console
- python39Packages.napari-svg
- python39Packages.openai
- python39Packages.openai-whisper
- python39Packages.pandas-stubs
- python39Packages.pims
- python39Packages.psd-tools
- python39Packages.pyarrow
- python39Packages.pyfftw
- python39Packages.recordlinkage
- python39Packages.runway-python
- python39Packages.scikitimage
- python39Packages.shap
- python39Packages.slicedimage
- python39Packages.sparse
- python39Packages.spectral-cube
- python39Packages.stanza
- python39Packages.streamz
- python39Packages.stumpy
- python39Packages.stytra
- python39Packages.tensorly
- python39Packages.test-tube
- python39Packages.tifffile
- python39Packages.tokenizers
- python39Packages.transformers
- python39Packages.vqgan-jax
- python39Packages.zcs
- tartube
- tartube-yt-dlp
