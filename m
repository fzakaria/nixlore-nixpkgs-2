From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow: add patch fixing NotImplementedError with numpy 1.20
Date: Sun, 01 Aug 2021 00:16:21 +0000
Message-ID: <132099.c890421175@nixpkgs.nixlore.dev>
In-Reply-To: <132099@nixpkgs.nixlore.dev>
References: <132099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132099#issuecomment-890421175
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132099` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages marked as broken and skipped:

- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.tensorflow-probability
- python39Packages.arviz
- python39Packages.dm-sonnet
- python39Packages.graph_nets
- python39Packages.optuna
- python39Packages.pymc3
- python39Packages.rl-coach
- python39Packages.tensorflow-probability

  19 packages built:

- gpt2tc
- libtensorflow
- python38Packages.baselines
- python38Packages.edward
- python38Packages.mask-rcnn
- python38Packages.scikit-tda
- python38Packages.tensorflow (python38Packages.tensorflow-build ,python38Packages.tensorflow-build_2 ,python38Packages.tensorflowWithoutCuda ,python38Packages.tensorflow_2)
- python38Packages.tensorflowWithCuda
- python38Packages.tflearn
- python38Packages.umap-learn
- python39Packages.baselines
- python39Packages.edward
- python39Packages.mask-rcnn
- python39Packages.scikit-tda
- python39Packages.tensorflow (python39Packages.tensorflow-build ,python39Packages.tensorflow-build_2 ,python39Packages.tensorflowWithoutCuda ,python39Packages.tensorflow_2)
- python39Packages.tensorflowWithCuda
- python39Packages.tflearn
- python39Packages.umap-learn
- tts
