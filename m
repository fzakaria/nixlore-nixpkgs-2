From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pymemcache: 3.4.4 -> 3.5.0
Date: Tue, 20 Jul 2021 08:20:51 +0000
Message-ID: <130431.c883199554@nixpkgs.nixlore.dev>
In-Reply-To: <130431@nixpkgs.nixlore.dev>
References: <130431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130431#issuecomment-883199554
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 130431` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages marked as broken and skipped:

- python38Packages.clifford
- python38Packages.dask-jobqueue
- python38Packages.dask-xgboost
- python38Packages.rl-coach
- python39Packages.dask-jobqueue
- python39Packages.dask-xgboost
- python39Packages.rl-coach

  12 packages failed to build and already failed to build on hydra master:

- buku: log was empty
- home-assistant: log was empty
- lexicon: log was empty
- python38Packages.gradient: log was empty
- python38Packages.spacy-transformers: log was empty
- python38Packages.streamz: log was empty
- python38Packages.tokenizers: log was empty
- python38Packages.transformers: log was empty
- python39Packages.gradient: log was empty
- python39Packages.streamz: log was empty
- python39Packages.tokenizers: log was empty
- python39Packages.transformers: log was empty

  77 packages failed to build and are new build failures:

- python38Packages.aplpy: log was empty
- python38Packages.asdf: log was empty
- python38Packages.glymur: log was empty
- python38Packages.image-match: log was empty
- python38Packages.imagecorruptions: log was empty
- python38Packages.imgaug: log was empty
- python38Packages.mask-rcnn: log was empty
- python38Packages.pyregion: log was empty
- python38Packages.pytest-astropy: log was empty
- python38Packages.pytest-astropy-header: log was empty
- python38Packages.reproject: log was empty
- python38Packages.slicedimage: log was empty
- python38Packages.spectral-cube: log was empty
- python38Packages.stumpy: log was empty
- python38Packages.stytra: log was empty
- python38Packages.sunpy: log was empty
- python38Packages.tensorly: log was empty
- python38Packages.tumpa: log was empty
- python38Packages.yalexs: log was empty
- python39Packages.aplpy: log was empty
- python39Packages.asdf: log was empty
- python39Packages.batchgenerators: log was empty
- python39Packages.caffe: log was empty
- python39Packages.dask: log was empty
- python39Packages.dask-gateway: log was empty
- python39Packages.dask-glm: log was empty
- python39Packages.dask-image: log was empty
- python39Packages.dask-mpi: log was empty
- python39Packages.datadog: log was empty
- python39Packages.datasets: log was empty
- python39Packages.deezer-python: log was empty
- python39Packages.distributed: log was empty
- python39Packages.duecredit: log was empty
- python39Packages.flask-limiter: log was empty
- python39Packages.fsspec: log was empty
- python39Packages.gcsfs: log was empty
- python39Packages.glymur: log was empty
- python39Packages.gradient_statsd: log was empty
- python39Packages.habanero: log was empty
- python39Packages.hangups: log was empty
- python39Packages.httpbin: log was empty
- python39Packages.image-match: log was empty
- python39Packages.imagecorruptions: log was empty
- python39Packages.imgaug: log was empty
- python39Packages.intake: log was empty
- python39Packages.johnnycanencrypt: log was empty
- python39Packages.knack: log was empty
- python39Packages.mask-rcnn: log was empty
- python39Packages.mastodon-py: log was empty
- python39Packages.mechanicalsoup: log was empty
- python39Packages.nvchecker: log was empty
- python39Packages.papis: log was empty
- python39Packages.pims: log was empty
- python39Packages.pubnub: log was empty
- python39Packages.pubnubsub-handler: log was empty
- python39Packages.pyfftw: log was empty
- python39Packages.pymemcache: log was empty
- python39Packages.pyregion: log was empty
- python39Packages.pytenable: log was empty
- python39Packages.pytest-astropy: log was empty
- python39Packages.pytest-astropy-header: log was empty
- python39Packages.pytest-httpbin: log was empty
- python39Packages.pytest-vcr: log was empty
- python39Packages.python-awair: log was empty
- python39Packages.pywemo: log was empty
- python39Packages.qiskit: log was empty
- python39Packages.qiskit-ibmq-provider: log was empty
- python39Packages.reproject: log was empty
- python39Packages.restfly: log was empty
- python39Packages.s3fs: log was empty
- python39Packages.scikitimage: log was empty
- python39Packages.slicedimage: log was empty
- python39Packages.spectral-cube: log was empty
- python39Packages.sunpy: log was empty
- python39Packages.tumpa: log was empty
- python39Packages.vcrpy: log was empty
- python39Packages.yalexs: log was empty

53 packages built:

- azure-cli
- haskellPackages.nvfetcher
- http-prompt
- httpie
- mastodon-archive
- nixops
- nvchecker (python38Packages.nvchecker)
- nvfetcher
- papis (python38Packages.papis)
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
- python38Packages.gradient_statsd
- python38Packages.habanero
- python38Packages.hangups
- python38Packages.httpbin
- python38Packages.intake
- python38Packages.johnnycanencrypt
- python38Packages.knack
- python38Packages.mastodon-py
- python38Packages.mechanicalsoup
- python38Packages.pims
- python38Packages.pubnub
- python38Packages.pubnubsub-handler
- python38Packages.pyfftw
- python38Packages.pymemcache
- python38Packages.pytenable
- python38Packages.pytest-httpbin
- python38Packages.pytest-vcr
- python38Packages.python-awair
- python38Packages.pywemo
- python38Packages.qiskit
- python38Packages.qiskit-ibmq-provider
- python38Packages.restfly
- python38Packages.s3fs
- python38Packages.scikitimage
- python38Packages.sparse
- python38Packages.vcrpy
