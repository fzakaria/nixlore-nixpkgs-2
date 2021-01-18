From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] argon2_cffi: 19.2.0 -> 20.1.0
Date: Mon, 18 Jan 2021 16:25:38 +0000
Message-ID: <99932.c762352205@nixpkgs.nixlore.dev>
In-Reply-To: <99932@nixpkgs.nixlore.dev>
References: <99932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99932#issuecomment-762352205
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 99932` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

12 packages marked as broken and skipped:

- etesync-dav
- mailman
- python37Packages.fastapi
- python37Packages.mailman
- python37Packages.mailman-hyperkitty
- python37Packages.qasm2image
- python37Packages.skein
- python38Packages.fastapi
- python38Packages.mailman
- python38Packages.mailman-hyperkitty
- python38Packages.qasm2image
- python38Packages.skein

  54 packages failed to build and are new build failures:

- devpi-client: log was empty
- devpi-server: log https://termbin.com/0fl1 <https://termbin.com/0fl1>
- python27Packages.ldaptor: log https://termbin.com/5vlw <https://termbin.com/5vlw>
- python27Packages.privacyidea-ldap-proxy: log was empty
- python37Packages.Nikola: log was empty
- python37Packages.colorcet: log was empty
- python37Packages.cufflinks: log was empty
- python37Packages.datashader: log was empty
- python37Packages.dockerspawner: log was empty
- python37Packages.hbmqtt: log https://termbin.com/g1fdb <https://termbin.com/g1fdb>
- python37Packages.holoviews: log was empty
- python37Packages.hvplot: log was empty
- python37Packages.intake: log was empty
- python37Packages.ipydatawidgets: log was empty
- python37Packages.kmapper: log was empty
- python37Packages.nbclient: log https://termbin.com/ed3q <https://termbin.com/ed3q>
- python37Packages.nbsmoke: log was empty
- python37Packages.papermill: log was empty
- python37Packages.privacyidea: log was empty
- python37Packages.qiskit: log was empty
- python37Packages.qiskit-aer: log was empty
- python37Packages.qiskit-aqua: log was empty
- python37Packages.qiskit-ibmq-provider: log was empty
- python37Packages.qiskit-ignis: log was empty
- python37Packages.qiskit-terra: log was empty
- python37Packages.runway-python: log was empty
- python37Packages.scikit-tda: log was empty
- python37Packages.stytra: log was empty
- python37Packages.vega: log was empty
- python38Packages.Nikola: log was empty
- python38Packages.colorcet: log was empty
- python38Packages.cufflinks: log was empty
- python38Packages.datashader: log was empty
- python38Packages.dockerspawner: log was empty
- python38Packages.hbmqtt: log https://termbin.com/bmoj <https://termbin.com/bmoj>
- python38Packages.holoviews: log was empty
- python38Packages.hvplot: log was empty
- python38Packages.intake: log was empty
- python38Packages.ipydatawidgets: log was empty
- python38Packages.kmapper: log was empty
- python38Packages.nbclient: log https://termbin.com/r2qj <https://termbin.com/r2qj>
- python38Packages.nbsmoke: log was empty
- python38Packages.papermill: log was empty
- python38Packages.privacyidea: log was empty
- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aer: log was empty
- python38Packages.qiskit-aqua: log was empty
- python38Packages.qiskit-ibmq-provider: log was empty
- python38Packages.qiskit-ignis: log was empty
- python38Packages.qiskit-terra: log was empty
- python38Packages.runway-python: log was empty
- python38Packages.scikit-tda: log was empty
- python38Packages.stytra: log was empty
- python38Packages.vega: log was empty

69 packages built:

- jupyter
- mitmproxy (python38Packages.mitmproxy)
- octoprint
- python27Packages.argon2_cffi
- python27Packages.passlib
- python37Packages.alerta-server
- python37Packages.ansible-kernel
- python37Packages.argon2_cffi
- python37Packages.batchspawner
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
- python37Packages.lightparam
- python37Packages.mitmproxy
- python37Packages.nbdime
- python37Packages.nix-kernel
- python37Packages.notebook
- python37Packages.notedown
- python37Packages.oauthenticator
- python37Packages.passlib
- python37Packages.pg8000
- python37Packages.pykeepass
- python37Packages.sentry-sdk
- python37Packages.trytond
- python37Packages.widgetsnbextension
- python38Packages.alerta-server
- python38Packages.ansible-kernel
- python38Packages.argon2_cffi
- python38Packages.batchspawner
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
- python38Packages.lightparam
- python38Packages.nbdime
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.oauthenticator
- python38Packages.passlib
- python38Packages.pg8000
- python38Packages.pykeepass
- python38Packages.sentry-sdk
- trytond (python38Packages.trytond)
- python38Packages.widgetsnbextension
- qutebrowser
- radicale (radicale3)
- radicale2

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.jupyterhub-systemdspawner:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.jupyterhub:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern ''npm', 'run', 'lessc', '--'' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python37Packages.nbdime:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.pg8000:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.jupyterhub-systemdspawner:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.jupyterhub:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern ''npm', 'run', 'lessc', '--'' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.nbdime:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.pg8000:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
