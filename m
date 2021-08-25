From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymemcache: 3.4.4 -> 3.5.0
Date: Wed, 25 Aug 2021 13:08:46 +0000
Message-ID: <130431.c905486809@nixpkgs.nixlore.dev>
In-Reply-To: <130431@nixpkgs.nixlore.dev>
References: <130431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130431#issuecomment-905486809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 130431` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

10 packages marked as broken and skipped:

- python38Packages.clifford
- python38Packages.dask-jobqueue
- python38Packages.dask-xgboost
- python38Packages.rl-coach
- python38Packages.spacy-transformers
- python39Packages.clifford
- python39Packages.dask-jobqueue
- python39Packages.dask-xgboost
- python39Packages.rl-coach
- python39Packages.spacy-transformers

  6 packages failed to build and already failed to build on hydra master:

- python38Packages.gradient: log was empty
- python38Packages.tokenizers: log was empty
- python38Packages.transformers: log was empty
- python39Packages.gradient: log was empty
- python39Packages.tokenizers: log was empty
- python39Packages.transformers: log was empty

143 packages built:

- azure-cli
- buku
- haskellPackages.nvfetcher
- home-assistant
- http-prompt
- httpie
- lexicon
- mastodon-archive
- nixops
- nvchecker (python39Packages.nvchecker)
- nvfetcher
- papis (python39Packages.papis)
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
- python38Packages.datadog
- python38Packages.datasets
- python38Packages.datashader
- python38Packages.deezer-python
- python38Packages.distributed
- python38Packages.duecredit
- python38Packages.fastparquet
- python38Packages.flask-limiter
- python38Packages.fsspec
- python38Packages.gcsfs
- python38Packages.glymur
- python38Packages.gradient_statsd
- python38Packages.habanero
- python38Packages.hangups
- python38Packages.httpbin
- python38Packages.image-match
- python38Packages.imagecorruptions
- python38Packages.imgaug
- python38Packages.intake
- python38Packages.johnnycanencrypt
- python38Packages.knack
- python38Packages.mask-rcnn
- python38Packages.mastodon-py
- python38Packages.mechanicalsoup
- python38Packages.nvchecker
- python38Packages.papis
- python38Packages.pims
- python38Packages.pubnub
- python38Packages.pubnubsub-handler
- python38Packages.pyfftw
- python38Packages.pymemcache
- python38Packages.pyregion
- python38Packages.pytenable
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytest-httpbin
- python38Packages.pytest-vcr
- python38Packages.python-awair
- python38Packages.pywemo
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.reproject
- python38Packages.restfly
- python38Packages.s3fs
- python38Packages.scikitimage
- python38Packages.slicedimage
- python38Packages.sparse
- python38Packages.spectral-cube
- python38Packages.streamz
- python38Packages.stumpy
- python38Packages.stytra
- python38Packages.sunpy
- python38Packages.tensorly
- python38Packages.tumpa
- python38Packages.vcrpy
- python38Packages.yalexs
- python39Packages.aplpy
- python39Packages.asdf
- python39Packages.batchgenerators
- python39Packages.caffe
- python39Packages.dask
- python39Packages.dask-gateway
- python39Packages.dask-glm
- python39Packages.dask-image
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.datadog
- python39Packages.datasets
- python39Packages.datashader
- python39Packages.deezer-python
- python39Packages.distributed
- python39Packages.duecredit
- python39Packages.fastparquet
- python39Packages.flask-limiter
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.glymur
- python39Packages.gradient_statsd
- python39Packages.habanero
- python39Packages.hangups
- python39Packages.httpbin
- python39Packages.image-match
- python39Packages.imagecorruptions
- python39Packages.imgaug
- python39Packages.intake
- python39Packages.johnnycanencrypt
- python39Packages.knack
- python39Packages.mask-rcnn
- python39Packages.mastodon-py
- python39Packages.mechanicalsoup
- python39Packages.pims
- python39Packages.pubnub
- python39Packages.pubnubsub-handler
- python39Packages.pyfftw
- python39Packages.pymemcache
- python39Packages.pyregion
- python39Packages.pytenable
- python39Packages.pytest-astropy
- python39Packages.pytest-astropy-header
- python39Packages.pytest-httpbin
- python39Packages.pytest-vcr
- python39Packages.python-awair
- python39Packages.pywemo
- python39Packages.qiskit
- python39Packages.qiskit-ibmq-provider
- python39Packages.reproject
- python39Packages.restfly
- python39Packages.s3fs
- python39Packages.scikitimage
- python39Packages.slicedimage
- python39Packages.sparse
- python39Packages.spectral-cube
- python39Packages.streamz
- python39Packages.stumpy
- python39Packages.stytra
- python39Packages.sunpy
- python39Packages.tensorly
- python39Packages.tumpa
- python39Packages.vcrpy
- python39Packages.yalexs
- tts
