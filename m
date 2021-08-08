From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.threadpoolctl: 2.1.0 -> 2.2.0
Date: Sun, 08 Aug 2021 04:53:30 +0000
Message-ID: <133074.c894742905@nixpkgs.nixlore.dev>
In-Reply-To: <133074@nixpkgs.nixlore.dev>
References: <133074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133074#issuecomment-894742905
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 133074` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

14 packages marked as broken and skipped:

- python38Packages.dask-xgboost
- python38Packages.mlxtend
- python38Packages.optuna
- python38Packages.pygbm
- python38Packages.shap
- python38Packages.sklearn-deap
- python38Packages.skorch
- python39Packages.dask-xgboost
- python39Packages.mlxtend
- python39Packages.optuna
- python39Packages.pygbm
- python39Packages.shap
- python39Packages.sklearn-deap
- python39Packages.skorch

  8 packages failed to build and already failed to build on hydra master:

- python38Packages.graspologic: log was empty
- python38Packages.pytorch-metric-learning: log was empty
- python38Packages.scikit-optimize: log was empty
- python38Packages.textacy: log was empty
- python39Packages.graspologic: log was empty
- python39Packages.pytorch-metric-learning: log was empty
- python39Packages.scikit-optimize: log was empty
- python39Packages.textacy: log was empty

68 packages built:

- python38Packages.batchgenerators
- python38Packages.bayesian-optimization
- python38Packages.cnvkit
- python38Packages.dask-glm
- python38Packages.dask-ml
- python38Packages.hdbscan
- python38Packages.hmmlearn
- python38Packages.hyppo
- python38Packages.ignite
- python38Packages.imbalanced-learn
- python38Packages.kmapper
- python38Packages.librosa
- python38Packages.lightgbm
- python38Packages.mlrose
- python38Packages.nilearn
- python38Packages.osmnx
- python38Packages.persim
- python38Packages.ppscore
- python38Packages.pynndescent
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ignis
- python38Packages.ripser
- python38Packages.rising
- python38Packages.scikit-bio
- python38Packages.scikit-learn
- python38Packages.scikit-tda
- python38Packages.seqeval
- python38Packages.threadpoolctl
- python38Packages.umap-learn
- python38Packages.vowpalwabbit
- python38Packages.word2vec
- python38Packages.xgboost
- python39Packages.batchgenerators
- python39Packages.bayesian-optimization
- python39Packages.cnvkit
- python39Packages.dask-glm
- python39Packages.dask-ml
- python39Packages.hdbscan
- python39Packages.hmmlearn
- python39Packages.hyppo
- python39Packages.ignite
- python39Packages.imbalanced-learn
- python39Packages.kmapper
- python39Packages.librosa
- python39Packages.lightgbm
- python39Packages.mlrose
- python39Packages.nilearn
- python39Packages.osmnx
- python39Packages.persim
- python39Packages.ppscore
- python39Packages.pynndescent
- python39Packages.qiskit
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ignis
- python39Packages.ripser
- python39Packages.rising
- python39Packages.scikit-bio
- python39Packages.scikit-learn
- python39Packages.scikit-tda
- python39Packages.seqeval
- python39Packages.threadpoolctl
- python39Packages.umap-learn
- python39Packages.vowpalwabbit
- python39Packages.word2vec
- python39Packages.xgboost
- tebreak
- tts
