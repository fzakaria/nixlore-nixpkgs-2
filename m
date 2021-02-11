From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.papermill: 2.2.2 -> 2.3.2
Date: Thu, 11 Feb 2021 01:06:51 +0000
Message-ID: <112687.c777144888@nixpkgs.nixlore.dev>
In-Reply-To: <112687@nixpkgs.nixlore.dev>
References: <112687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112687#issuecomment-777144888
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112687` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

6 packages marked as broken and skipped:

- ihaskell
- python37Packages.optuna
- python37Packages.skein
- python38Packages.optuna
- python38Packages.skein
- python39Packages.skein

  24 packages failed to build and are new build failures:

- python37Packages.dftfit: log was empty
- python37Packages.intake: log https://termbin.com/ycmy <https://termbin.com/ycmy>
- python37Packages.jupyterlab-git: log was empty
- python37Packages.nbdime: log https://termbin.com/6ggg <https://termbin.com/6ggg>
- python37Packages.pymatgen-lammps: log https://termbin.com/f9by <https://termbin.com/f9by>
- python37Packages.qiskit: log was empty
- python37Packages.qiskit-aer: log was empty
- python37Packages.qiskit-aqua: log was empty
- python37Packages.qiskit-ibmq-provider: log was empty
- python37Packages.qiskit-ignis: log was empty
- python37Packages.qiskit-terra: log https://termbin.com/6b96 <https://termbin.com/6b96>
- python37Packages.robotframework-tools: log https://termbin.com/k1j2 <https://termbin.com/k1j2>
- python38Packages.dftfit: log was empty
- python38Packages.intake: log https://termbin.com/11rd <https://termbin.com/11rd>
- python38Packages.jupyterlab-git: log was empty
- python38Packages.nbdime: log https://termbin.com/vur5 <https://termbin.com/vur5>
- python38Packages.pymatgen-lammps: log https://termbin.com/cogu <https://termbin.com/cogu>
- python38Packages.robotframework-tools: log https://termbin.com/s1qa <https://termbin.com/s1qa>
- python39Packages.jupyterlab-git: log was empty
- python39Packages.modeled: log was empty
- python39Packages.moretools: log was empty
- python39Packages.nbdime: log https://termbin.com/sx8j <https://termbin.com/sx8j>
- python39Packages.robotframework-tools: log was empty
- python39Packages.zetup: log https://termbin.com/pu77 <https://termbin.com/pu77>

177 packages built:

- ansible-lint (python38Packages.ansible-lint)
- cq-editor
- deeptools
- jupyter
- nbstripout
- piston-cli
- python37Packages.Nikola
- python37Packages.Pweave
- python37Packages.ansible-kernel
- python37Packages.ansible-lint
- python37Packages.batchspawner
- python37Packages.catboost
- python37Packages.chart-studio
- python37Packages.colorcet
- python37Packages.cufflinks
- python37Packages.dash
- python37Packages.datashader
- python37Packages.dockerspawner
- python37Packages.holoviews
- python37Packages.hvplot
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
- python37Packages.jupyterlab_launcher
- python37Packages.jupyterlab_server
- python37Packages.jupytext
- python37Packages.kmapper
- python37Packages.lammps-cython
- python37Packages.lightparam
- python37Packages.livelossplot
- python37Packages.modeled
- python37Packages.moretools
- python37Packages.myfitnesspal
- python37Packages.nbclient
- python37Packages.nbconflux
- python37Packages.nbconvert
- python37Packages.nbformat
- python37Packages.nbmerge
- python37Packages.nbsmoke
- python37Packages.nbsphinx
- python37Packages.nbval
- python37Packages.nix-kernel
- python37Packages.notebook
- python37Packages.notedown
- python37Packages.oauthenticator
- python37Packages.onnx
- python37Packages.papermill
- python37Packages.perfplot
- python37Packages.phik
- python37Packages.plotly
- python37Packages.pymatgen
- python37Packages.rich
- python37Packages.runway-python
- python37Packages.spyder
- python37Packages.spyder_3
- python37Packages.stytra
- python37Packages.sumo
- python37Packages.vega
- python37Packages.widgetsnbextension
- python37Packages.zetup
- python38Packages.Nikola
- python38Packages.Pweave
- python38Packages.ansible-kernel
- python38Packages.batchspawner
- python38Packages.catboost
- python38Packages.chart-studio
- python38Packages.colorcet
- python38Packages.cufflinks
- python38Packages.dash
- python38Packages.datashader
- python38Packages.dockerspawner
- python38Packages.holoviews
- python38Packages.hvplot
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
- python38Packages.jupyterlab_launcher
- python38Packages.jupyterlab_server
- python38Packages.jupytext
- python38Packages.kmapper
- python38Packages.lammps-cython
- python38Packages.lightparam
- python38Packages.livelossplot
- python38Packages.modeled
- python38Packages.moretools
- python38Packages.myfitnesspal
- python38Packages.nbclient
- python38Packages.nbconflux
- python38Packages.nbconvert
- python38Packages.nbformat
- python38Packages.nbmerge
- python38Packages.nbsmoke
- python38Packages.nbsphinx
- python38Packages.nbval
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.oauthenticator
- python38Packages.onnx
- python38Packages.papermill
- python38Packages.perfplot
- python38Packages.phik
- python38Packages.plotly
- python38Packages.pymatgen
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python38Packages.qiskit-terra
- python38Packages.rich
- python38Packages.runway-python
- spyder (python38Packages.spyder)
- python38Packages.spyder_3
- python38Packages.stytra
- python38Packages.sumo
- python38Packages.vega
- python38Packages.widgetsnbextension
- python38Packages.zetup
- python39Packages.Nikola
- python39Packages.Pweave
- python39Packages.batchspawner
- python39Packages.chart-studio
- python39Packages.dash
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
- python39Packages.jupyterlab_launcher
- python39Packages.jupyterlab_server
- python39Packages.jupytext
- python39Packages.kmapper
- python39Packages.lightparam
- python39Packages.livelossplot
- python39Packages.nbclient
- python39Packages.nbconflux
- python39Packages.nbconvert
- python39Packages.nbformat
- python39Packages.nbmerge
- python39Packages.nbsphinx
- python39Packages.nbval
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.onnx
- python39Packages.papermill
- python39Packages.plotly
- python39Packages.widgetsnbextension
- snakemake
- theharvester

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.jupyterhub:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''npm', 'run', 'lessc', '--'' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.jupyterhub:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''npm', 'run', 'lessc', '--'' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.jupyterhub:

Please consider this feature to be alpha.

A substituteInPlace with an unmatched pattern got detected:
```
substituteStream(): WARNING: pattern ''npm', 'run', 'lessc', '--'' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.
