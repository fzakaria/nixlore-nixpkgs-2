From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] envoy: init at 1.16.2
Date: Sat, 16 Jan 2021 02:11:16 +0000
Message-ID: <108741.c761294546@nixpkgs.nixlore.dev>
In-Reply-To: <108741@nixpkgs.nixlore.dev>
References: <108741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108741#issuecomment-761294546
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108741` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  26 packages marked as broken and skipped:

- python37Packages.arviz
- python37Packages.dm-sonnet
- python37Packages.graph_nets
- python37Packages.optuna
- python37Packages.pymc3
- python37Packages.rl-coach
- python37Packages.tensorflow-probability
- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python38Packages.tensorflow-probability
- python39Packages.baselines
- python39Packages.dm-sonnet
- python39Packages.edward
- python39Packages.graph_nets
- python39Packages.tensorflow
- python39Packages.tensorflow-build
- python39Packages.tensorflow-build_2
- python39Packages.tensorflow-probability
- python39Packages.tensorflowWithCuda
- python39Packages.tensorflowWithoutCuda
- python39Packages.tensorflow_2
- python39Packages.tflearn

  1 package failed to build:

- tts

  16 packages built:

- bazel-remote
- bazel-watcher
- envoy
- gvisor
- python37Packages.baselines
- python37Packages.edward
- python37Packages.mask-rcnn
- python37Packages.tensorflow (python37Packages.tensorflow-build ,python37Packages.tensorflow-build_2 ,python37Packages.tensorflowWithoutCuda ,python37Packages.tensorflow_2)
- python37Packages.tensorflowWithCuda
- python37Packages.tflearn
- python38Packages.baselines
- python38Packages.edward
- python38Packages.mask-rcnn
- python38Packages.tensorflow (python38Packages.tensorflow-build ,python38Packages.tensorflow-build_2 ,python38Packages.tensorflowWithoutCuda ,python38Packages.tensorflow_2)
- python38Packages.tensorflowWithCuda
- python38Packages.tflearn
