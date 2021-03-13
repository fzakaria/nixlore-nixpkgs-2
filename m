From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ddt: 1.4.1 -> 1.4.2
Date: Sat, 13 Mar 2021 00:54:02 +0000
Message-ID: <116112.c797835739@nixpkgs.nixlore.dev>
In-Reply-To: <116112@nixpkgs.nixlore.dev>
References: <116112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116112#issuecomment-797835739
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116112` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- mlflow-server
- python38Packages.mlflow
- python38Packages.sunpy
- python39Packages.mlflow

  5 packages failed to build and already failed to build on hydra master:

- apache-airflow: log was empty
- python38Packages.jupyterlab-git: log was empty
- python38Packages.nbdime: log was empty
- python39Packages.jupyterlab-git: log was empty
- python39Packages.nbdime: log was empty

50 packages built:

- agda-pkg
- checkov
- dvc
- dvc-with-remotes
- fdroidserver
- git-repo-updater
- git-up
- legit
- lexicon
- mathlibtools (python38Packages.mathlibtools)
- octoprint
- opentimestamps-client
- pantalaimon
- portmod
- pubs
- python38Packages.GitPython
- python38Packages.accuweather
- python38Packages.aioresponses
- python38Packages.bandit
- python38Packages.cccolutils
- python38Packages.ddt
- python38Packages.git-sweep
- python38Packages.opentimestamps
- python38Packages.pyairnow
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.stytra
- python38Packages.zeep
- python39Packages.GitPython
- python39Packages.accuweather
- python39Packages.aioresponses
- python39Packages.bandit
- python39Packages.cccolutils
- python39Packages.ddt
- python39Packages.git-sweep
- python39Packages.opentimestamps
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.zeep
- snakemake
- terraform-compliance
- trufflehog
