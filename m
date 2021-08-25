From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.smbprotocol: 1.6.1 -> 1.6.2
Date: Wed, 25 Aug 2021 09:51:57 +0000
Message-ID: <135632.c905352692@nixpkgs.nixlore.dev>
In-Reply-To: <135632@nixpkgs.nixlore.dev>
References: <135632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135632#issuecomment-905352692
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135632` at 772bbb40 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages marked as broken and skipped:

- python38Packages.caffe
- python38Packages.dask-gateway
- python38Packages.dask-jobqueue
- python38Packages.dask-ml
- python38Packages.dask-mpi
- python38Packages.dask-xgboost
- python38Packages.datashader
- python38Packages.spacy-transformers
- python38Packages.streamz
- python38Packages.stumpy
- python39Packages.caffe
- python39Packages.dask-gateway
- python39Packages.dask-jobqueue
- python39Packages.dask-ml
- python39Packages.dask-mpi
- python39Packages.dask-xgboost
- python39Packages.datashader
- python39Packages.spacy-transformers
- python39Packages.streamz
- python39Packages.stumpy

  50 packages failed to build:

- python38Packages.aplpy <https://gist.github.com/2629c492eb6000c656915f636916e585>
- python38Packages.asdf <https://gist.github.com/857e9e0875ec013193d29144a4814bf4>
- python38Packages.batchgenerators <https://gist.github.com/4d357788cb508685a8ce890c1a0d81ea>
- python38Packages.dask <https://gist.github.com/e0d7df860616a794142600e1a449950f>
- python38Packages.dask-image <https://gist.github.com/ff55c78664fcf166ee7f82bfdb8b8bcf>
- python38Packages.glymur <https://gist.github.com/b62d7dd8fd24bc77bc8ff938f46743a3>
- python38Packages.image-match <https://gist.github.com/73755ebb055da7ab4a2cdb646db85aa1>
- python38Packages.imagecorruptions <https://gist.github.com/d5eeb98304febc4403c938d42ffdbf62>
- python38Packages.imgaug <https://gist.github.com/f71ff2e9b2cf0d533ce66602cbfb6a2e>
- python38Packages.mask-rcnn <https://gist.github.com/06b42266bb4713b566bc7814866bafe5>
- python38Packages.pims <https://gist.github.com/0d8a437d15ef7f525e5c6ab2fc1470ff>
- python38Packages.pyfftw <https://gist.github.com/4aeb164afdfe181cc067f029139e5fc3>
- python38Packages.pyregion <https://gist.github.com/a5cfc60b92f37704e62610a92b514202>
- python38Packages.pytest-astropy <https://gist.github.com/194800c147382f0c393fd8046d630153>
- python38Packages.pytest-astropy-header <https://gist.github.com/926d16eb4881ed1eceacfa031f833ec6>
- python38Packages.reproject <https://gist.github.com/270d77b23e5e3d19c18d70ad20c31556>
- python38Packages.rl-coach <https://gist.github.com/6e95966bc582d444e526be8410d5fe17>
- python38Packages.scikitimage <https://gist.github.com/9018c305a04902a804322b2aadaa4112>
- python38Packages.slicedimage <https://gist.github.com/db06a2ac902bc9cb160fb0c05d6fdb60>
- python38Packages.sparse <https://gist.github.com/624fbad24da0e3455d8c9ea05103bfd2>
- python38Packages.stytra <https://gist.github.com/c2cc84dd1a6b9617f41e11f8de79bc35>
- python38Packages.sunpy <https://gist.github.com/673a2732967004da0381a7c21927c904>
- python38Packages.tensorly <https://gist.github.com/e503e6c4196c4265f401924b5c84f785>
- python38Packages.tokenizers <https://gist.github.com/ee1b7360af9a46a34dd09e9cd148cd76>
- python38Packages.transformers <https://gist.github.com/8bb016378c496025688f6a02e3cba2a9>
- python39Packages.aplpy <https://gist.github.com/a3155a707624ab54fff4e5c3fe0df412>
- python39Packages.asdf <https://gist.github.com/db792a71f4d3637677a71208ad682ba2>
- python39Packages.batchgenerators <https://gist.github.com/f799af940610ff08ceab7b1dfaa042e4>
- python39Packages.dask <https://gist.github.com/9bf42a450577d3c14c4adca3933fa69b>
- python39Packages.dask-image <https://gist.github.com/b150dbab7bf4632e2d02d4842b1ce279>
- python39Packages.glymur <https://gist.github.com/928cebc0370f4d5cab11b831f9004483>
- python39Packages.image-match <https://gist.github.com/1777d3db6fadf2c6fbeef46842461b6a>
- python39Packages.imagecorruptions <https://gist.github.com/2b0d5cc3d3c9bec5240530437433a583>
- python39Packages.imgaug <https://gist.github.com/536f43e4921a238a7bdbb780d75e080f>
- python39Packages.mask-rcnn <https://gist.github.com/9894f869db9e9396aa95934203039a8a>
- python39Packages.pims <https://gist.github.com/30a02a7a67bbe60891663a6fdf5e4072>
- python39Packages.pyfftw <https://gist.github.com/5203cc1ece7724e7ac7d04cc4c5311f7>
- python39Packages.pyregion <https://gist.github.com/dec8adc5d1032bef4fa4f0ec58b9df58>
- python39Packages.pytest-astropy <https://gist.github.com/b78975ae6497dba55fb5bfc1fc03586e>
- python39Packages.pytest-astropy-header <https://gist.github.com/1f82399e4ca269a5d1b35a42ef648514>
- python39Packages.reproject <https://gist.github.com/9006e898565ea5ac2204c0c92af0775b>
- python39Packages.rl-coach <https://gist.github.com/f5622acf082f6db7b53058d2415b72d8>
- python39Packages.scikitimage <https://gist.github.com/4f39855a65a09389675f826f366a131a>
- python39Packages.slicedimage <https://gist.github.com/c09f75354eae991754e09c41ab40457f>
- python39Packages.sparse <https://gist.github.com/a6a9be2d8f433c384aed6acdba4181b6>
- python39Packages.stytra <https://gist.github.com/a49b9805dbf9055be08a7e4243e4c0b6>
- python39Packages.sunpy <https://gist.github.com/59118dca692edcbc9cc203ed0e8eab3a>
- python39Packages.tensorly <https://gist.github.com/c6138ea3eec9b019483324e4a9a9e010>
- python39Packages.tokenizers <https://gist.github.com/f36e325ae0557878342fc10b235f505d>
- python39Packages.transformers <https://gist.github.com/f41d847f6e2465c202a2ff32bd7a5a61>

  9 packages skipped due to time constraints:

- python38Packages.clifford
- python38Packages.dask-glm
- python38Packages.intake
- python38Packages.spectral-cube
- python39Packages.clifford
- python39Packages.dask-glm
- python39Packages.intake
- python39Packages.spectral-cube
- tts

  12 packages built successfully:

- python38Packages.datasets
- python38Packages.fastparquet
- python38Packages.fsspec
- python38Packages.gcsfs
- python38Packages.s3fs
- python38Packages.smbprotocol
- python39Packages.datasets
- python39Packages.fastparquet
- python39Packages.fsspec
- python39Packages.gcsfs
- python39Packages.s3fs
- python39Packages.smbprotocol

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
