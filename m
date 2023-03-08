From: "GabrielDougherty" <GabrielDougherty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pandoc: remove reference to warp
Date: Wed, 08 Mar 2023 22:02:43 +0000
Message-ID: <219931.c1460936347@nixpkgs.nixlore.dev>
In-Reply-To: <219931@nixpkgs.nixlore.dev>
References: <219931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219931#issuecomment-1460936347
X-GitHub-Login: GabrielDougherty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 219931` run on aarch64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  43 packages marked as broken and skipped:

- cardboard
- getoptions
- ghostwriter
- gssdp-tools
- gssdp_1_6
- gupnp-tools
- manim
- napari
- notcurses
- openvino
- python310Packages.Nikola
- python310Packages.arviz
- python310Packages.augmax
- python310Packages.bambi
- python310Packages.batchspawner
- python310Packages.dalle-mini
- python310Packages.dockerspawner
- python310Packages.elegy
- python310Packages.jupyterhub
- python310Packages.jupyterhub-ldapauthenticator
- python310Packages.jupyterhub-systemdspawner
- python310Packages.jupyterhub-tmpauthenticator
- python310Packages.n3fit
- python310Packages.napari
- python310Packages.napari-npe2
- python310Packages.oauthenticator
- python310Packages.openvino
- python310Packages.pymc
- python310Packages.treex
- python310Packages.validphys2
- python311Packages.Nikola
- python311Packages.augmax
- python311Packages.batchspawner
- python311Packages.dockerspawner
- python311Packages.jupyterhub
- python311Packages.jupyterhub-ldapauthenticator
- python311Packages.jupyterhub-systemdspawner
- python311Packages.jupyterhub-tmpauthenticator
- python311Packages.oauthenticator
- python311Packages.openvino
- python311Packages.validphys2
- run-scaled
- validphys2

  11 packages failed to build:

- jupyter
- python310Packages.ansible-kernel
- python310Packages.jupyter-server-mathjax
- python310Packages.jupyterlab-git
- python310Packages.nbdime
- python311Packages.ansible-kernel
- python311Packages.httpie
- python311Packages.httpie-ntlm
- python311Packages.jupyter-server-mathjax
- python311Packages.jupyterlab-git
- python311Packages.nbdime

  95 packages built:

- actionlint
- apksigcopier
- bashblog
- bup
- coursera-dl
- dogdns
- eget
- emanote
- exa
- fend
- gg-scm
- git-annex (haskellPackages.git-annex)
- git-ftp
- git-open
- gocryptfs
- haskellPackages.digestive-functors-heist
- haskellPackages.emanote
- haskellPackages.hackage-cli
- haskellPackages.heist
- haskellPackages.heist-extra
- haskellPackages.http-io-streams
- haskellPackages.serversession-frontend-snap
- haskellPackages.snap
- haskellPackages.snaplet-ghcjs
- haskellPackages.snaplet-i18n
- haskellPackages.snaplet-persistent
- haskellPackages.snaplet-purescript
- haskellPackages.snaplet-sqlite-simple
- haskellPackages.web-fpco
- http-prompt
- httpie (python310Packages.httpie)
- jo
- lsd
- memo
- mp3fs
- mpdcron
- nix-info-tested
- nominatim
- ov
- pandoc
- passExtensions.pass-checkup
- python310Packages.einops
- python310Packages.git-annex-adapter
- python310Packages.httpie-ntlm
- python310Packages.jupyter
- python310Packages.jupyter-lsp
- python310Packages.jupyter-server
- python310Packages.jupyterlab
- python310Packages.jupyterlab-lsp
- python310Packages.jupyterlab_launcher
- python310Packages.jupyterlab_server
- python310Packages.jupytext
- python310Packages.mkdocs-jupyter
- python310Packages.nbclassic
- python310Packages.nix-kernel
- python310Packages.notebook
- python310Packages.notebook-shim
- python310Packages.notedown
- python310Packages.pelican
- python310Packages.phik
- python310Packages.pymoo
- python310Packages.pypandoc
- python310Packages.pytm
- python310Packages.pytomlpp
- python310Packages.reportengine
- python310Packages.vector
- python310Packages.vega
- python310Packages.xarray-einstats
- python311Packages.einops
- python311Packages.git-annex-adapter
- python311Packages.jupyter
- python311Packages.jupyter-lsp
- python311Packages.jupyter-server
- python311Packages.jupyterlab
- python311Packages.jupyterlab-lsp
- python311Packages.jupyterlab_launcher
- python311Packages.jupyterlab_server
- python311Packages.jupytext
- python311Packages.mkdocs-jupyter
- python311Packages.nbclassic
- python311Packages.nix-kernel
- python311Packages.notebook
- python311Packages.notebook-shim
- python311Packages.notedown
- python311Packages.pelican
- python311Packages.pypandoc
- python311Packages.pytm
- python311Packages.pytomlpp
- python311Packages.reportengine
- python311Packages.vega
- ripgrep-all
- scriv
- shellcheck
- vimPlugins.cmp-pandoc-nvim
- wayback-machine-archiver
