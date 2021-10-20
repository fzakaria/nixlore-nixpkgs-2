From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.threadpoolctl: 2.2.0 -> 3.0.0
Date: Wed, 20 Oct 2021 22:20:03 +0000
Message-ID: <142398.c948080502@nixpkgs.nixlore.dev>
In-Reply-To: <142398@nixpkgs.nixlore.dev>
References: <142398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142398#issuecomment-948080502
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

results of `nixpkgs-review` on x86_64-linux:

```
14 packages marked as broken and skipped:
python38Packages.dask-xgboost python38Packages.mlxtend python38Packages.optuna python38Packages.pygbm python38Packages.shap python38Packages.sklearn-deap python38Packages.skorch python39Packages.dask-xgboost python39Packages.mlxtend python39Packages.optuna python39Packages.pygbm python39Packages.shap python39Packages.sklearn-deap python39Packages.skorch

12 packages failed to build:
python38Packages.graspologic python38Packages.pytorch-metric-learning python38Packages.qiskit python38Packages.qiskit-aqua python38Packages.vowpalwabbit python38Packages.xgboost python39Packages.graspologic python39Packages.pytorch-metric-learning python39Packages.qiskit python39Packages.qiskit-aqua python39Packages.vowpalwabbit python39Packages.xgboost

73 packages built:
intensity-normalization paperless python38Packages.batchgenerators python38Packages.bayesian-optimization python38Packages.cnvkit python38Packages.dask-glm python38Packages.dask-ml python38Packages.hdbscan python38Packages.hmmlearn python38Packages.hyppo python38Packages.ignite python38Packages.imbalanced-learn python38Packages.intensity-normalization python38Packages.kmapper python38Packages.librosa python38Packages.lightgbm python38Packages.mlrose python38Packages.nilearn python38Packages.osmnx python38Packages.persim python38Packages.pot python38Packages.ppscore python38Packages.pynndescent python38Packages.qiskit-ignis python38Packages.ripser python38Packages.rising python38Packages.scikit-bio python38Packages.scikitlearn python38Packages.scikit-learn-extra python38Packages.scikit-optimize python38Packages.scikit-survival python38Packages.scikit-tda python38Packages.seqeval python38Packages.textacy python38Packages.threadpoolctl python38Packages.umap-learn python38Packages.word2vec python39Packages.batchgenerators python39Packages.bayesian-optimization python39Packages.cnvkit python39Packages.dask-glm python39Packages.dask-ml python39Packages.hdbscan python39Packages.hmmlearn python39Packages.hyppo python39Packages.ignite python39Packages.imbalanced-learn python39Packages.kmapper python39Packages.librosa python39Packages.lightgbm python39Packages.mlrose python39Packages.nilearn python39Packages.osmnx python39Packages.persim python39Packages.pot python39Packages.ppscore python39Packages.pynndescent python39Packages.qiskit-ignis python39Packages.ripser python39Packages.rising python39Packages.scikit-bio python39Packages.scikitlearn python39Packages.scikit-learn-extra python39Packages.scikit-optimize python39Packages.scikit-survival python39Packages.scikit-tda python39Packages.seqeval python39Packages.textacy python39Packages.threadpoolctl python39Packages.umap-learn python39Packages.word2vec tebreak tts
```
