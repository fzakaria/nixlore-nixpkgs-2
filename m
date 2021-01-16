From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notebook: disable flaky KernelCullingTest
Date: Sat, 16 Jan 2021 20:48:40 +0000
Message-ID: <109514.c761644894@nixpkgs.nixlore.dev>
In-Reply-To: <109514@nixpkgs.nixlore.dev>
References: <109514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109514#issuecomment-761644894
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 109514` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- ihaskell
- python37Packages.skein
- python38Packages.skein
- python39Packages.skein

  4 packages failed to build:

- python37Packages.Nikola
- python38Packages.Nikola
- python39Packages.Nikola
- python39Packages.scikit-tda

  125 packages built:

- ansible-lint (python38Packages.ansible-lint)
- jupyter
- python37Packages.ansible-kernel
- python37Packages.ansible-lint
- python37Packages.batchspawner
- python37Packages.colorcet
- python37Packages.cufflinks
- python37Packages.datashader
- python37Packages.dockerspawner
- python37Packages.holoviews
- python37Packages.hvplot
- python37Packages.intake
- python37Packages.ipydatawidgets
- python37Packages.ipympl
- python37Packages.ipyvue
- python37Packages.ipyvuetify
- python37Packages.ipywidgets
- python37Packages.jupyter
- python37Packages.jupyter-sphinx
- python37Packages.jupyterhub
- python37Packages.jupyterhub-ldapauthenticator
- python37Packages.jupyterhub-systemdspawner
- python37Packages.jupyterhub-tmpauthenticator
- python37Packages.jupyterlab
- python37Packages.jupyterlab-git
- python37Packages.jupyterlab_launcher
- python37Packages.jupyterlab_server
- python37Packages.kmapper
- python37Packages.lightparam
- python37Packages.myfitnesspal
- python37Packages.nbclient
- python37Packages.nbdime
- python37Packages.nbsmoke
- python37Packages.nix-kernel
- python37Packages.notebook
- python37Packages.notedown
- python37Packages.oauthenticator
- python37Packages.papermill
- python37Packages.perfplot
- python37Packages.qiskit
- python37Packages.qiskit-aer
- python37Packages.qiskit-aqua
- python37Packages.qiskit-ibmq-provider
- python37Packages.qiskit-ignis
- python37Packages.qiskit-terra
- python37Packages.rich
- python37Packages.runway-python
- python37Packages.scikit-tda
- python37Packages.stytra
- python37Packages.vega
- python37Packages.widgetsnbextension
- python38Packages.ansible-kernel
- python38Packages.batchspawner
- python38Packages.colorcet
- python38Packages.cufflinks
- python38Packages.datashader
- python38Packages.dockerspawner
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.intake
- python38Packages.ipydatawidgets
- python38Packages.ipympl
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jupyter
- python38Packages.jupyter-sphinx
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.jupyterlab
- python38Packages.jupyterlab-git
- python38Packages.jupyterlab_launcher
- python38Packages.jupyterlab_server
- python38Packages.kmapper
- python38Packages.lightparam
- python38Packages.myfitnesspal
- python38Packages.nbclient
- python38Packages.nbdime
- python38Packages.nbsmoke
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.oauthenticator
- python38Packages.papermill
- python38Packages.perfplot
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.rich
- python38Packages.runway-python
- python38Packages.scikit-tda
- python38Packages.stytra
- python38Packages.vega
- python38Packages.widgetsnbextension
- python39Packages.batchspawner
- python39Packages.dockerspawner
- python39Packages.ipympl
- python39Packages.ipyvue
- python39Packages.ipyvuetify
- python39Packages.ipywidgets
- python39Packages.jupyter
- python39Packages.jupyter-sphinx
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.jupyterlab
- python39Packages.jupyterlab-git
- python39Packages.jupyterlab_launcher
- python39Packages.jupyterlab_server
- python39Packages.kmapper
- python39Packages.lightparam
- python39Packages.nbclient
- python39Packages.nbdime
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.papermill
- python39Packages.widgetsnbextension
