From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [darwin] python3Packages.notebook: disable networking tests on darwin
Date: Sat, 04 Dec 2021 13:16:23 +0000
Message-ID: <148507.c986025884@nixpkgs.nixlore.dev>
In-Reply-To: <148507@nixpkgs.nixlore.dev>
References: <148507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148507#issuecomment-986025884
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 148507` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  36 packages marked as broken and skipped:

- python38Packages.Nikola
- python38Packages.batchspawner
- python38Packages.dockerspawner
- python38Packages.einops
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.oauthenticator
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-finance
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-machine-learning
- python38Packages.qiskit-optimization
- python38Packages.skein
- python39Packages.Nikola
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.einops
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.oauthenticator
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-finance
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-machine-learning
- python39Packages.qiskit-optimization
- python39Packages.skein

  40 packages failed to build:

- jupyter
- python38Packages.ipydatawidgets
- python38Packages.jupyterlab
- python38Packages.jupyterlab-git
- python38Packages.jupytext
- python38Packages.nbclient
- python38Packages.nbdime
- python38Packages.papermill
- python38Packages.scikit-tda
- python39Packages.ansible-kernel
- python39Packages.atomman
- python39Packages.cufflinks
- python39Packages.ipydatawidgets
- python39Packages.ipympl
- python39Packages.ipyvue
- python39Packages.ipyvuetify
- python39Packages.ipywidgets
- python39Packages.jupyter
- python39Packages.jupyter-sphinx
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab_launcher
- python39Packages.jupytext
- python39Packages.kmapper
- python39Packages.lightparam
- python39Packages.nbclassic
- python39Packages.nbclient
- python39Packages.nbdime
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.papermill
- python39Packages.potentials
- python39Packages.pydeck
- python39Packages.qiskit-nature
- python39Packages.qiskit-terra
- python39Packages.scikit-tda
- python39Packages.stytra
- python39Packages.vega
- python39Packages.widgetsnbextension

  23 packages built:

- python38Packages.ansible-kernel
- python38Packages.atomman
- python38Packages.cufflinks
- python38Packages.ipympl
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jupyter
- python38Packages.jupyter-sphinx
- python38Packages.jupyterlab_launcher
- python38Packages.kmapper
- python38Packages.lightparam
- python38Packages.nbclassic
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.potentials
- python38Packages.pydeck
- python38Packages.qiskit-nature
- python38Packages.qiskit-terra
- python38Packages.stytra
- python38Packages.vega
- python38Packages.widgetsnbextension
