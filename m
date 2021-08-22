From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.notebook: 6.4.0 -> 6.4.3
Date: Sun, 22 Aug 2021 03:47:49 +0000
Message-ID: <135099.c903208894@nixpkgs.nixlore.dev>
In-Reply-To: <135099@nixpkgs.nixlore.dev>
References: <135099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135099#issuecomment-903208894
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135099` at e3372fa3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.datashader
- python39Packages.datashader

  28 packages failed to build:

- python38Packages.batchspawner <https://gist.github.com/583a1f4331d671f391fdfbe8b2e42cce>
- python38Packages.dockerspawner <https://gist.github.com/fb9d242264d1be32c83c75c8391a30cc>
- python38Packages.ipydatawidgets <https://gist.github.com/1d52b05d7d399e1ec42b1529f532e7d3>
- python38Packages.jupyterhub <https://gist.github.com/b45cdba4dd1e6fbdfdf64d1c3532af6d>
- python38Packages.jupyterhub-ldapauthenticator <https://gist.github.com/62d217f7a76b0e6a45690ae27420cfaf>
- python38Packages.jupyterhub-systemdspawner <https://gist.github.com/1eb470fdf84f6981d24b96e56ca7977a>
- python38Packages.jupyterhub-tmpauthenticator <https://gist.github.com/9d88b8b0dfc6264e37d8c915292fb523>
- python38Packages.jupyterlab-git <https://gist.github.com/091b1612ab27a7475dba85abd5a45715>
- python38Packages.kmapper <https://gist.github.com/16362ef90acd0d2d90980243febd6959>
- python38Packages.nbdime <https://gist.github.com/9b8e8eb5c9c502a973060e811610843e>
- python38Packages.oauthenticator <https://gist.github.com/816d94e790a2a7c2414357fbc7aeaba3>
- python38Packages.qiskit-terra <https://gist.github.com/81b1b839e399e13d570f35560588e52d>
- python38Packages.scikit-tda <https://gist.github.com/4ac78cd9fd362f85d7fd9102673ab6a0>
- python38Packages.skein <https://gist.github.com/378dab178b01f2ad5434217cb97b8b56>
- python38Packages.stytra <https://gist.github.com/743ff028ceca5c94a9adb15d88137be5>
- python39Packages.ipydatawidgets <https://gist.github.com/d60f703787c0f3a0cfd954189da8a855>
- python39Packages.jupyterlab-git <https://gist.github.com/0689e3a2981b5e68f70b52de866a2d84>
- python39Packages.kmapper <https://gist.github.com/f599276b5297186fb3906234fd0a6973>
- python39Packages.nbdime <https://gist.github.com/11c02ca41173551818856d07cbcc8f48>
- python39Packages.qiskit <https://gist.github.com/beb30eaaff0d6599f4b80d12d7cb7b6d>
- python39Packages.qiskit-aer <https://gist.github.com/eec62fb49aaf76dcfa45893677fa5780>
- python39Packages.qiskit-aqua <https://gist.github.com/68aa5dc3c2390deb760449465af135fa>
- python39Packages.qiskit-ibmq-provider <https://gist.github.com/e4b858d184e0e9867f1fc0c7e9e660e7>
- python39Packages.qiskit-ignis <https://gist.github.com/265eca90a174ef10246614a3a0cf2623>
- python39Packages.qiskit-terra <https://gist.github.com/33dfb9556102ada354237a2c1ad5ed1e>
- python39Packages.scikit-tda <https://gist.github.com/7ec8e1243e33c751d40e18d4cff8e11e>
- python39Packages.skein <https://gist.github.com/ee5c4dd6e99b7f3cd23936e78f778d72>
- python39Packages.stytra <https://gist.github.com/1aba8b0e0e9059123aeaa994a060f3d2>

  7 packages skipped due to time constraints:

- nixos-install-tools
- python38Packages.intake
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis

  57 packages built successfully:

- jupyter
- python38Packages.Nikola
- python38Packages.ansible-kernel
- python38Packages.cufflinks
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.ipympl
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jupyter
- python38Packages.jupyter-sphinx
- python38Packages.jupyterlab
- python38Packages.jupyterlab_launcher
- python38Packages.jupytext
- python38Packages.lightparam
- python38Packages.nbclassic
- python38Packages.nbclient
- python38Packages.nbsmoke
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.papermill
- python38Packages.vega
- python38Packages.widgetsnbextension
- python39Packages.Nikola
- python39Packages.ansible-kernel
- python39Packages.batchspawner
- python39Packages.cufflinks
- python39Packages.dockerspawner
- python39Packages.holoviews
- python39Packages.hvplot
- python39Packages.intake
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
- python39Packages.jupytext
- python39Packages.lightparam
- python39Packages.nbclassic
- python39Packages.nbclient
- python39Packages.nbsmoke
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.papermill
- python39Packages.vega
- python39Packages.widgetsnbextension

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135099` at e3372fa3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages failed to build:

- python38Packages.batchspawner <https://gist.github.com/23c9889df9e988a1e9443016de1d56e5>
- python38Packages.dockerspawner <https://gist.github.com/1e4be2a141ee64da936afc33602fd9db>
- python38Packages.ipydatawidgets <https://gist.github.com/e0553bb02bf5493192f43bd8f9fe5e92>
- python38Packages.jupyterhub <https://gist.github.com/4d68ab9aecab647c8fad5f56b5801c42>
- python38Packages.jupyterhub-ldapauthenticator <https://gist.github.com/43c1d0fc0425520e3ed89148d896a546>
- python38Packages.jupyterhub-systemdspawner <https://gist.github.com/ef2d3058b93b3489a495beb970c51acf>
- python38Packages.jupyterhub-tmpauthenticator <https://gist.github.com/0e6af159e508cb291fd0729992319131>
- python38Packages.jupyterlab-git <https://gist.github.com/b6cf98069583a67eeeaac622e841f203>
- python38Packages.nbdime <https://gist.github.com/5a5b037a4c9ead4d4617ce7952345fc8>
- python38Packages.oauthenticator <https://gist.github.com/fdf170bff385a976cb0565a84283d176>
- python38Packages.skein <https://gist.github.com/948cf5460364880c7377b13fe7d3b783>
- python39Packages.ipydatawidgets <https://gist.github.com/6c2d64e06e5a46615298d84481a88fb8>
- python39Packages.jupyterlab-git <https://gist.github.com/8dd4d89ba41ca31e1ace626defe071d3>
- python39Packages.nbdime <https://gist.github.com/3f6b79d5015a729a96948996a373bfa7>
- python39Packages.skein <https://gist.github.com/1c8364bffceb309801c32408a86b177a>

  11 packages skipped due to time constraints:

- nixos-install-tools
- python38Packages.datashader
- python38Packages.qiskit
- python38Packages.qiskit-aer
- python38Packages.qiskit-aqua
- python38Packages.qiskit-ibmq-provider
- python38Packages.qiskit-ignis
- python39Packages.datashader
- python39Packages.intake
- sage
- ...

  71 packages built successfully:

- ihaskell
- jupyter
- python38Packages.Nikola
- python38Packages.ansible-kernel
- python38Packages.cufflinks
- python38Packages.holoviews
- python38Packages.hvplot
- python38Packages.intake
- python38Packages.ipympl
- python38Packages.ipyvue
- python38Packages.ipyvuetify
- python38Packages.ipywidgets
- python38Packages.jupyter
- python38Packages.jupyter-sphinx
- python38Packages.jupyterlab
- python38Packages.jupyterlab_launcher
- python38Packages.jupytext
- python38Packages.kmapper
- python38Packages.lightparam
- python38Packages.nbclassic
- python38Packages.nbclient
- python38Packages.nbsmoke
- python38Packages.nix-kernel
- python38Packages.notebook
- python38Packages.notedown
- python38Packages.papermill
- python38Packages.qiskit-terra
- python38Packages.scikit-tda
- python38Packages.stytra
- python38Packages.vega
- python38Packages.widgetsnbextension
- python39Packages.Nikola
- python39Packages.ansible-kernel
- python39Packages.batchspawner
- python39Packages.cufflinks
- python39Packages.dockerspawner
- python39Packages.holoviews
- python39Packages.hvplot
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
- python39Packages.jupytext
- python39Packages.kmapper
- python39Packages.lightparam
- python39Packages.nbclassic
- python39Packages.nbclient
- python39Packages.nbsmoke
- python39Packages.nix-kernel
- python39Packages.notebook
- python39Packages.notedown
- python39Packages.oauthenticator
- python39Packages.papermill
- python39Packages.qiskit
- python39Packages.qiskit-aer
- python39Packages.qiskit-aqua
- python39Packages.qiskit-ibmq-provider
- python39Packages.qiskit-ignis
- python39Packages.qiskit-terra
- python39Packages.scikit-tda
- python39Packages.stytra
- python39Packages.vega
- python39Packages.widgetsnbextension

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
