From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python310Packages.censys: 2.2.0 -> 2.2.2, python310Packages.argcomplete: 2.1.1 -> 3.1.1
Date: Tue, 27 Jun 2023 20:18:18 +0000
Message-ID: <230911.c1610157489@nixpkgs.nixlore.dev>
In-Reply-To: <230911@nixpkgs.nixlore.dev>
References: <230911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230911#issuecomment-1610157489
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 230911` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  54 packages failed to build:

- apache-airflow
- apache-airflow.dist
- cmake-language-server
- cmake-language-server.dist
- commitizen
- commitizen.dist
- dart-sass
- nuget-to-nix
- pipx (python310Packages.pipx)
- pipx.dist (python310Packages.pipx.dist)
- protoc-gen-dart
- python310Packages.censys
- python310Packages.censys.dist
- python310Packages.jedi-language-server
- python310Packages.jedi-language-server.dist
- python310Packages.lsprotocol
- python310Packages.lsprotocol.dist
- python310Packages.nox
- python310Packages.nox.dist
- python310Packages.pygls
- python310Packages.pygls.dist
- python310Packages.python-lsp-ruff
- python310Packages.python-lsp-ruff.dist
- yq (python310Packages.yq)
- yq.dist (python310Packages.yq.dist)
- python311Packages.censys
- python311Packages.censys.dist
- python311Packages.jedi-language-server
- python311Packages.jedi-language-server.dist
- python311Packages.lsprotocol
- python311Packages.lsprotocol.dist
- python311Packages.nox
- python311Packages.nox.dist
- python311Packages.pipx
- python311Packages.pipx.dist
- python311Packages.pygls
- python311Packages.pygls.dist
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.yq
- python311Packages.yq.dist
- ruff-lsp
- ruff-lsp.dist
- shopware-cli
- stubby
- stubby.man
- stubby.stubbyExampleJson
- theharvester
- theharvester.dist
- tockloader
- tockloader.dist
- vimPlugins.YouCompleteMe
- vscode-extensions.ms-python.python
- ycmd

  73 packages built:

- barman
- barman.dist
- checkov
- checkov.dist
- clickable
- clickable.dist
- cloud-custodian
- cloud-custodian.dist
- cwltool
- cwltool.dist
- datalad
- datalad.dist
- diffoscope
- diffoscope.dist
- diffoscope.man
- diffoscopeMinimal
- diffoscopeMinimal.dist
- diffoscopeMinimal.man
- dvc-with-remotes
- dvc-with-remotes.dist
- gallia
- gallia.dist
- git-aggregator
- git-aggregator.dist
- lenovo-legion
- lenovo-legion.dist
- linkchecker
- linkchecker.dist
- meraki-cli
- meraki-cli.dist
- pubs
- pubs.dist
- python310Packages.amcrest
- python310Packages.amcrest.dist
- python310Packages.argcomplete
- python310Packages.argcomplete.dist
- python310Packages.dvc-azure
- python310Packages.dvc-azure.dist
- python310Packages.enhancements
- python310Packages.enhancements.dist
- python310Packages.heudiconv
- python310Packages.heudiconv.dist
- python310Packages.knack
- python310Packages.knack.dist
- python310Packages.milc
- python310Packages.milc.dist
- sdkmanager (python310Packages.sdkmanager)
- sdkmanager.dist (python310Packages.sdkmanager.dist)
- python311Packages.amcrest
- python311Packages.amcrest.dist
- python311Packages.argcomplete
- python311Packages.argcomplete.dist
- python311Packages.dvc-azure
- python311Packages.dvc-azure.dist
- python311Packages.enhancements
- python311Packages.enhancements.dist
- python311Packages.heudiconv
- python311Packages.heudiconv.dist
- python311Packages.knack
- python311Packages.knack.dist
- python311Packages.milc
- python311Packages.milc.dist
- python311Packages.sdkmanager
- python311Packages.sdkmanager.dist
- qmk
- qmk.dist
- ssh-mitm
- ssh-mitm.dist
- styx
- styx.lib
- styx.themes
- wlc
- wlc.dist
