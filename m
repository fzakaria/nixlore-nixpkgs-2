From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] hdf5: make possible to use the v1.10 API
Date: Sun, 04 Apr 2021 12:35:26 +0000
Message-ID: <118454.c813025712@nixpkgs.nixlore.dev>
In-Reply-To: <118454@nixpkgs.nixlore.dev>
References: <118454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118454#issuecomment-813025712
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118454` at 6ef6455f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  36 packages marked as broken and skipped:

- mlflow-server
- python38Packages.arviz
- python38Packages.clifford
- python38Packages.dask-jobqueue
- python38Packages.dask-xgboost
- python38Packages.dftfit
- python38Packages.geopandas
- python38Packages.lammps-cython
- python38Packages.mlflow
- python38Packages.mlxtend
- ...

  48 packages failed to build:

- python39Packages.Quandl <https://gist.github.com/1299d8b72c14370144cdb2d5be7d42ce> (python39Packages.quandl)
- python39Packages.acoustics <https://gist.github.com/a29c517c9ad49443e03b0bd5407cf523>
- python39Packages.aioinflux <https://gist.github.com/fa071dfac7f97ec906058e5a1ab1a1d7>
- python39Packages.altair <https://gist.github.com/c41e0b4107fb5c13ab1bbe9011c58d43>
- python39Packages.apptools <https://gist.github.com/71ea6eaefa1f0d80d36381b0356b8d7f>
- python39Packages.asdf <https://gist.github.com/f9a048a43d44805bdc569bf6913d0ddc>
- python39Packages.bkcharts <https://gist.github.com/d03841fd475cd90904d6d4db5a2d16c0>
- python39Packages.csvs-to-sqlite <https://gist.github.com/0f6cecc4473097edaaabf29a69ac8f58>
- python39Packages.dask <https://gist.github.com/530b073f4b0f07c52e7d3acd7ad4fb4d>
- python39Packages.drms <https://gist.github.com/5d0a0f55052fa4f7c9313f7d663d2ae5>
- python39Packages.envisage <https://gist.github.com/b5150906f594d6075626e40c6e6fd484>
- python39Packages.flammkuchen <https://gist.github.com/d67758375fc41e157fb13ab5ffe8b937>
- python39Packages.glymur <https://gist.github.com/a9d4d6485d8803591effc321cece1637>
- python39Packages.holoviews <https://gist.github.com/ef7b5b4c60347ebe49c621fca5756a18>
- python39Packages.huggingface-hub <https://gist.github.com/d39f2bd5e28875c2600a069c3300450f>
- python39Packages.hvplot <https://gist.github.com/e2b171add53f941217eabb4dffb93ded>
- python39Packages.influxdb <https://gist.github.com/9e8d0b9c21a569d17b4e7825c0c41927>
- python39Packages.mesa <https://gist.github.com/ac943552e693b0dfd4cedfc6d615b0e2>
- python39Packages.mplfinance <https://gist.github.com/810cce62d686076da5d53e2f4cb4b42e>
- python39Packages.osmpythontools <https://gist.github.com/e6beb5171e4f269cd373c16194e9bca7>
- python39Packages.pandas <https://gist.github.com/c13d2fd18680f84b83e7ea6b760b708a>
- python39Packages.pandas-datareader <https://gist.github.com/1810d43b5cec4364060b287aa598d6f0>
- python39Packages.panel <https://gist.github.com/db6396e3b079e781324577652afb3738>
- python39Packages.parfive <https://gist.github.com/b82b1ae1147bc0494cab6bfec1c213ee>
- python39Packages.partd <https://gist.github.com/955d748770d9dd8c63d85390f092cdb2>
- python39Packages.ppscore <https://gist.github.com/c78f1c2e25dc2dab3338bea7dd6d3663>
- python39Packages.pvlib <https://gist.github.com/a61d2420125795c9709cfa58e9fd08b4>
- python39Packages.pymatgen <https://gist.github.com/d1f067613c4f424cbe61af9881d15ee0>
- python39Packages.pytest-astropy <https://gist.github.com/4953c0610750d9ba00c1c782fc062057>
- python39Packages.pytest-astropy-header <https://gist.github.com/8418edcb5b48b21ea8e447a18b60a462>
- python39Packages.pytrends <https://gist.github.com/a4e630d28152f41e004ed343db67f5a3>
- python39Packages.pywick <https://gist.github.com/6af743e77fc4dac50d38cec23b5d0f92>
- python39Packages.rapidfuzz <https://gist.github.com/63a27aa006bb04e232e8d7921d1e4b45>
- python39Packages.sagemaker <https://gist.github.com/26a87c0e82f204c8c484448b1774e6c0>
- python39Packages.scikit-bio <https://gist.github.com/4b0a4dd96f23d783d0c25249e0ffd830>
- python39Packages.scikitimage <https://gist.github.com/c30bc2317838dddb4bb713fe8d43e7d9>
- python39Packages.seaborn <https://gist.github.com/c404010cdd61b75bc615e1671d9f966a>
- python39Packages.slicer <https://gist.github.com/1bffcebd669d34a8b9b2bb4fd354dd30>
- python39Packages.spyder-kernels_0_5 <https://gist.github.com/a891c5cda0db80667466db5ee274fdac>
- python39Packages.tablib <https://gist.github.com/ea650bc581502f2d6acb2537fda826b8>
- python39Packages.test-tube <https://gist.github.com/f1cc8e4fc13bd7f87d4ce2fa07cdd319>
- python39Packages.tqdm <https://gist.github.com/971935850bb8cf021171b121efcbc5fc>
- python39Packages.traittypes <https://gist.github.com/56ff817b7f7341df66889ecb762d8c02>
- python39Packages.vega <https://gist.github.com/34dfdd854b5b50043b14cf9c984eee30>
- python39Packages.vega_datasets <https://gist.github.com/e28ce4d046af3561bad221ef357ba513>
- python39Packages.vidstab <https://gist.github.com/e1f9f5749df2b7467320fbb50276edb5>
- python39Packages.xarray <https://gist.github.com/b60862d6284426ded1fbbedfd8554f01>
- python39Packages.yfinance <https://gist.github.com/74de419c1e51dafa4598a8b3a721dcd3>

  325 packages skipped due to time constraints:

- aiodnsbrute
- apache-airflow
- backblaze-b2
- check_systemd
- checkov
- conan
- cq-editor
- csvs-to-sqlite (python38Packages.csvs-to-sqlite)
- deja-dup
- digikam
- ...

  1 package built successfully:

- python39Packages.tables

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

--------

Result of `nixpkgs-review pr 118454` at 6ef6455f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  58 packages marked as broken and skipped:

- mlflow-server
- python38Packages.arviz
- python38Packages.caffe
- python38Packages.clifford
- python38Packages.cnvkit
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- ...

  2 packages failed to build:

- python38Packages.apptools <https://gist.github.com/85ef6b6c0763f9aa7e97b59df458ad18>
- python38Packages.flammkuchen <https://gist.github.com/48fc7d71089cf3b10fcf3c0985733245>

  314 packages skipped due to time constraints:

- aiodnsbrute
- apache-airflow
- backblaze-b2
- check_systemd
- checkov
- conan
- cq-editor
- csvs-to-sqlite (python38Packages.csvs-to-sqlite)
- deja-dup
- digikam
- ...

  26 packages built successfully:

- graph-cli
- python38Packages.Quandl (python38Packages.quandl)
- python38Packages.bkcharts
- python38Packages.dask
- python38Packages.drms
- python38Packages.glymur
- python38Packages.holoviews
- python38Packages.huggingface-hub
- python38Packages.influxdb
- python38Packages.mplfinance
- python38Packages.pandas
- python38Packages.panel
- python38Packages.partd
- python38Packages.phik
- python38Packages.pims
- python38Packages.pytest-astropy
- python38Packages.pytest-astropy-header
- python38Packages.pytrends
- python38Packages.rapidfuzz
- python38Packages.scikitimage
- python38Packages.seaborn
- python38Packages.tables
- python38Packages.tqdm
- python38Packages.vega_datasets
- python38Packages.vidstab
- python38Packages.yfinance

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
