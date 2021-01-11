From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tensorflow_2: 2.3.2 -> 2.4.0
Date: Mon, 11 Jan 2021 08:32:37 +0000
Message-ID: <108923.c757716292@nixpkgs.nixlore.dev>
In-Reply-To: <108923@nixpkgs.nixlore.dev>
References: <108923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108923#issuecomment-757716292
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108923` [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python37Packages.rl-coach
- python38Packages.rl-coach

  27 packages failed to build:

- python37Packages.arviz
- python37Packages.baselines
- python37Packages.dm-sonnet
- python37Packages.edward
- python37Packages.graph_nets
- python37Packages.mask-rcnn
- python37Packages.optuna
- python37Packages.pymc3
- python37Packages.tensorflow (python37Packages.tensorflow-build ,python37Packages.tensorflow-build_2 ,python37Packages.tensorflowWithoutCuda ,python37Packages.tensorflow_2)
- python37Packages.tensorflow-bin (python37Packages.tensorflow-bin_2)
- python37Packages.tensorflow-probability
- python37Packages.tensorflowWithCuda
- python37Packages.tflearn
- python37Packages.torchgpipe
- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.tensorflow-probability
- python38Packages.torchgpipe
- python39Packages.dm-sonnet
- python39Packages.graph_nets
- python39Packages.pytorch-metric-learning
- python39Packages.tensorflow-probability
- python39Packages.torchgpipe
- tts

  64 packages built:

- python37Packages.flatbuffers
- python37Packages.gviz-api
- python37Packages.ignite
- python37Packages.pyro-ppl
- python37Packages.pytorch (python37Packages.pytorchWithoutCuda)
- python37Packages.pytorch-lightning
- python37Packages.pytorch-metric-learning
- python37Packages.pytorchWithCuda
- python37Packages.pywick
- python37Packages.rising
- python37Packages.shap
- python37Packages.skorch
- python37Packages.slicer
- python37Packages.tensorboard-plugin-profile
- python37Packages.tensorboard-plugin-wit
- python37Packages.tensorboardx
- python37Packages.tensorflow-estimator (python37Packages.tensorflow-estimator_2)
- python37Packages.tensorflow-tensorboard (python37Packages.tensorflow-tensorboard_2)
- python37Packages.test-tube
- python37Packages.torchvision
- python38Packages.baselines
- python38Packages.edward
- python38Packages.flatbuffers
- python38Packages.gviz-api
- python38Packages.ignite
- python38Packages.mask-rcnn
- python38Packages.pyro-ppl
- python38Packages.pytorch (python38Packages.pytorchWithoutCuda)
- python38Packages.pytorch-lightning
- python38Packages.pytorch-metric-learning
- python38Packages.pytorchWithCuda
- python38Packages.pywick
- python38Packages.rising
- python38Packages.shap
- python38Packages.skorch
- python38Packages.slicer
- python38Packages.tensorboard-plugin-profile
- python38Packages.tensorboard-plugin-wit
- python38Packages.tensorboardx
- python38Packages.tensorflow (python38Packages.tensorflow-build ,python38Packages.tensorflow-build_2 ,python38Packages.tensorflowWithoutCuda ,python38Packages.tensorflow_2)
- python38Packages.tensorflow-estimator (python38Packages.tensorflow-estimator_2)
- python38Packages.tensorflow-tensorboard (python38Packages.tensorflow-tensorboard_2)
- python38Packages.tensorflowWithCuda
- python38Packages.test-tube
- python38Packages.tflearn
- python38Packages.torchvision
- python39Packages.baselines
- python39Packages.edward
- python39Packages.flatbuffers
- python39Packages.gviz-api
- python39Packages.ignite
- python39Packages.pyro-ppl
- python39Packages.pytorch (python39Packages.pytorchWithoutCuda)
- python39Packages.pytorch-lightning
- python39Packages.pytorchWithCuda
- python39Packages.rising
- python39Packages.tensorboard-plugin-profile
- python39Packages.tensorboard-plugin-wit
- python39Packages.tensorflow (python39Packages.tensorflow-build ,python39Packages.tensorflow-build_2 ,python39Packages.tensorflowWithoutCuda ,python39Packages.tensorflow_2)
- python39Packages.tensorflow-estimator (python39Packages.tensorflow-estimator_2)
- python39Packages.tensorflow-tensorboard (python39Packages.tensorflow-tensorboard_2)
- python39Packages.tensorflowWithCuda
- python39Packages.tflearn
- python39Packages.torchvision
