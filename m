From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_pythonPackages.debugpy:_1.4.3_=E2=86=92_1.5.0?=
Date: Mon, 18 Oct 2021 18:42:41 +0000
Message-ID: <141887.c946059625@nixpkgs.nixlore.dev>
In-Reply-To: <141887@nixpkgs.nixlore.dev>
References: <141887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141887#issuecomment-946059625
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 141887` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python38Packages.skein
- python39Packages.skein

  24 packages failed to build and already failed to build on hydra master:

- cq-editor: log was empty
- python38Packages.ansible-kernel: log was empty
- python38Packages.einops: log was empty
- python38Packages.ipydatawidgets: log was empty
- python38Packages.jupyterlab-git: log was empty
- python38Packages.mayavi: log was empty
- python38Packages.nbdime: log was empty
- python38Packages.nbval: log was empty
- python38Packages.onnx: log was empty
- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aqua: log was empty
- python38Packages.robotframework-tools: log was empty
- python38Packages.spyder: log was empty
- python39Packages.ansible-kernel: log was empty
- python39Packages.einops: log was empty
- python39Packages.ipydatawidgets: log was empty
- python39Packages.jupyterlab-git: log was empty
- python39Packages.mayavi: log was empty
- python39Packages.nbdime: log was empty
- python39Packages.nbval: log was empty
- python39Packages.onnx: log was empty
- python39Packages.qiskit: log was empty
- python39Packages.qiskit-aqua: log was empty
- python39Packages.robotframework-tools: log was empty

  1 package failed to build and are new build failure:

- home-assistant: log was empty

125 packages built:

- coconut (python39Packages.coconut)
- ihaskell
- inkcut
- inkscape-extensions.inkcut
- jupyter
- opsdroid
- python38Packages.Nikola
- python38Packages.Pweave
- python38Packages.bash_kernel
- python38Packages.batchspawner
- python38Packages.coconut
- python38Packages.cufflinks
- python38Packages.datashader
- python38Packages.debugpy
- python38Packages.dockerspawner
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.intake
- python38Packages.ipykernel
- python38Packages.ipympl
- python38Packages.ipyparallel
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jupyter
- python38Packages.jupyter-c-kernel
- python38Packages.jupyter-sphinx
- python38Packages.jupyter_console
- python38Packages.jupyter_server
- python38Packages.jupyterhub
- python38Packages.jupyterhub-ldapauthenticator
- python38Packages.jupyterhub-systemdspawner
- python38Packages.jupyterhub-tmpauthenticator
- python38Packages.jupyterlab
- python38Packages.jupyterlab_launcher
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.kmapper
- python38Packages.lightparam
- python38Packages.livelossplot
- python38Packages.metakernel
- python38Packages.modeled
- python38Packages.moretools
- python38Packages.nbclassic
- python38Packages.nbclient
- python38Packages.nbconflux
- python38Packages.nbconvert
- python38Packages.nbsmoke
- python38Packages.nbsphinx
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.oauthenticator
- python38Packages.papermill
- python38Packages.phik
- python38Packages.pygmo
- python38Packages.qiskit-aer
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.qtconsole
- python38Packages.spyder-kernels
- python38Packages.stytra
- python38Packages.vega
- python38Packages.widgetsnbextension
- python38Packages.zetup
- python39Packages.Nikola
- python39Packages.Pweave
- python39Packages.bash_kernel
- python39Packages.batchspawner
- python39Packages.cufflinks
- python39Packages.datashader
- python39Packages.debugpy
- python39Packages.dockerspawner
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.intake
- python39Packages.ipykernel
- python39Packages.ipympl
- python39Packages.ipyparallel
- python39Packages.ipyvue
- python39Packages.ipyvuetify
- python39Packages.ipywidgets
- python39Packages.jupyter
- python39Packages.jupyter-c-kernel
- python39Packages.jupyter-sphinx
- python39Packages.jupyter_console
- python39Packages.jupyter_server
- python39Packages.jupyterhub
- python39Packages.jupyterhub-ldapauthenticator
- python39Packages.jupyterhub-systemdspawner
- python39Packages.jupyterhub-tmpauthenticator
- python39Packages.jupyterlab
- python39Packages.jupyterlab_launcher
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.kmapper
- python39Packages.lightparam
- python39Packages.livelossplot
- python39Packages.metakernel
- python39Packages.modeled
- python39Packages.moretools
- python39Packages.nbclassic
- python39Packages.nbclient
- python39Packages.nbconflux
- python39Packages.nbconvert
- python39Packages.nbsmoke
- python39Packages.nbsphinx
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.papermill
- python39Packages.phik
- python39Packages.pygmo
- python39Packages.qiskit-aer
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.qtconsole
- python39Packages.spyder-kernels
- python39Packages.stytra
- python39Packages.vega
- python39Packages.widgetsnbextension
- python39Packages.zetup

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

ihaskell:

An empty (vendor) directory got detected.

If this is a go package try replacing vendorSha256 = "0sjjj9z1dhilhpc8pq4154czrb79z9cm044jvn75kxcjv6v5l2m5";
with vendorSha256 = null;
