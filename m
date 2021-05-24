From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.scikit-learn: unbreak darwin
Date: Mon, 24 May 2021 16:38:03 +0000
Message-ID: <124255.r666958561@nixpkgs.nixlore.dev>
In-Reply-To: <124255@nixpkgs.nixlore.dev>
References: <124255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124255#pullrequestreview-666958561
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 124255` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  30 packages marked as broken and skipped:

- python38Packages.cnvkit
- python38Packages.dask-xgboost
- python38Packages.dftfit
- python38Packages.ignite
- python38Packages.mlxtend
- python38Packages.optuna
- python38Packages.osmnx
- python38Packages.pygbm
- python38Packages.pytorch-metric-learning
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ignis
- python38Packages.shap
- python38Packages.sklearn-deap
- python38Packages.skorch
- python38Packages.textacy
- python39Packages.cnvkit
- python39Packages.dask-xgboost
- python39Packages.ignite
- python39Packages.mlxtend
- python39Packages.optuna
- python39Packages.osmnx
- python39Packages.pytorch-metric-learning
- python39Packages.qiskit
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ignis
- python39Packages.sklearn-deap
- python39Packages.skorch
- tebreak
- tts

  14 packages failed to build:

- python38Packages.graspologic
- python38Packages.hyppo
- python38Packages.lightgbm
- python38Packages.nilearn
- python38Packages.scikit-optimize
- python38Packages.scikit-tda
- python38Packages.umap-learn
- python38Packages.word2vec
- python38Packages.xgboost
- python39Packages.lightgbm
- python39Packages.nilearn
- python39Packages.scikit-optimize
- python39Packages.word2vec
- python39Packages.xgboost

  33 packages built:

- python38Packages.batchgenerators
- python38Packages.bayesian-optimization
- python38Packages.dask-glm
- python38Packages.dask-ml
- python38Packages.hdbscan
- python38Packages.hmmlearn
- python38Packages.imbalanced-learn
- python38Packages.kmapper
- python38Packages.librosa
- python38Packages.mlrose
- python38Packages.persim
- python38Packages.ppscore
- python38Packages.pynndescent
- python38Packages.ripser
- python38Packages.scikit-bio
- python38Packages.scikitlearn (python38Packages.scikit-learn)
- python38Packages.seqeval
- python38Packages.vowpalwabbit
- python39Packages.batchgenerators
- python39Packages.bayesian-optimization
- python39Packages.dask-glm
- python39Packages.hdbscan
- python39Packages.hmmlearn
- python39Packages.imbalanced-learn
- python39Packages.kmapper
- python39Packages.mlrose
- python39Packages.persim
- python39Packages.ppscore
- python39Packages.ripser
- python39Packages.scikit-bio
- python39Packages.scikitlearn (python39Packages.scikit-learn)
- python39Packages.seqeval
- python39Packages.vowpalwabbit

Reviewed-by: rmcgibbo <rmcgibbo@users.noreply.github.com>
