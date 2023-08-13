From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.furo: 2023.5.20 -> 2023.7.26
Date: Sun, 13 Aug 2023 00:50:55 +0000
Message-ID: <248378.c1676166356@nixpkgs.nixlore.dev>
In-Reply-To: <248378@nixpkgs.nixlore.dev>
References: <248378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248378#issuecomment-1676166356
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 248378` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages marked as broken and skipped:

- python310Packages.flask-appbuilder
- python310Packages.flask-appbuilder.dist
- python310Packages.pytest-quickcheck
- python310Packages.pytest-quickcheck.dist
- python311Packages.flask-appbuilder
- python311Packages.flask-appbuilder.dist
- python311Packages.libretranslate
- python311Packages.libretranslate.dist
- python311Packages.pytest-quickcheck
- python311Packages.pytest-quickcheck.dist

  8 packages failed to build:

- pentestgpt
- pentestgpt.dist
- pianotrans
- pianotrans.dist
- python310Packages.langchain
- python310Packages.langchain.dist
- python310Packages.piano-transcription-inference
- python310Packages.piano-transcription-inference.dist

  130 packages built:

- adenum
- apache-airflow
- apache-airflow.dist
- calibre-web
- calibre-web.dist
- cantoolz
- cantoolz.dist
- cmake-language-server
- cmake-language-server.dist
- fava
- fava.dist
- git-remote-codecommit
- git-remote-codecommit.dist
- kitty
- kitty.kitten
- kitty.shell_integration
- kitty.terminfo
- ledfx
- ledfx.dist
- libretranslate (python310Packages.libretranslate)
- libretranslate.dist (python310Packages.libretranslate.dist)
- minigalaxy
- minigalaxy.dist
- octoprint
- octoprint.dist
- open-stage-control
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- pgcli (python310Packages.pgcli)
- pgcli.dist (python310Packages.pgcli.dist)
- pwndbg
- pwntools (python310Packages.pwntools)
- pwntools.dist (python310Packages.pwntools.dist)
- pyload-ng
- pyload-ng.dist
- python310Packages.flask-babel
- python310Packages.flask-babel.dist
- python310Packages.flask-babel.doc
- python310Packages.flask-security-too
- python310Packages.flask-security-too.dist
- python310Packages.furo
- python310Packages.furo.dist
- python310Packages.jedi-language-server
- python310Packages.jedi-language-server.dist
- python310Packages.lsprotocol
- python310Packages.lsprotocol.dist
- python310Packages.mido
- python310Packages.mido.dist
- python310Packages.nox
- python310Packages.nox.dist
- python310Packages.pgspecial
- python310Packages.pgspecial.dist
- python310Packages.pgvector
- python310Packages.pgvector.dist
- python310Packages.psycopg
- python310Packages.psycopg.dist
- python310Packages.psycopg.doc
- python310Packages.pygls
- python310Packages.pygls.dist
- python310Packages.pyproject-api
- python310Packages.pyproject-api.dist
- python310Packages.pyproject-api.doc
- python310Packages.python-lsp-ruff
- python310Packages.python-lsp-ruff.dist
- python310Packages.python-rtmidi
- python310Packages.python-rtmidi.dist
- python310Packages.routeros-api
- python310Packages.routeros-api.dist
- python310Packages.scikit-rf
- python310Packages.scikit-rf.dist
- python310Packages.tox
- python310Packages.tox.dist
- python311Packages.flask-babel
- python311Packages.flask-babel.dist
- python311Packages.flask-babel.doc
- python311Packages.furo
- python311Packages.furo.dist
- python311Packages.jedi-language-server
- python311Packages.jedi-language-server.dist
- python311Packages.lsprotocol
- python311Packages.lsprotocol.dist
- python311Packages.mido
- python311Packages.mido.dist
- python311Packages.nox
- python311Packages.nox.dist
- python311Packages.pgcli
- python311Packages.pgcli.dist
- python311Packages.pgspecial
- python311Packages.pgspecial.dist
- python311Packages.pgvector
- python311Packages.pgvector.dist
- python311Packages.psycopg
- python311Packages.psycopg.dist
- python311Packages.psycopg.doc
- python311Packages.pwntools
- python311Packages.pwntools.dist
- python311Packages.pygls
- python311Packages.pygls.dist
- python311Packages.pyproject-api
- python311Packages.pyproject-api.dist
- python311Packages.pyproject-api.doc
- python311Packages.python-lsp-ruff
- python311Packages.python-lsp-ruff.dist
- python311Packages.python-rtmidi
- python311Packages.python-rtmidi.dist
- python311Packages.routeros-api
- python311Packages.routeros-api.dist
- python311Packages.scikit-rf
- python311Packages.scikit-rf.dist
- python311Packages.tox
- python311Packages.tox.dist
- ruff-lsp
- ruff-lsp.dist
- searx
- searx.dist
- searxng
- searxng.dist
- selinux-python
- selinux-sandbox
- setools
- setools.dist
- turses
- turses.dist
- twtxt
- twtxt.dist
- vimPlugins.YouCompleteMe
- vscode-extensions.ms-python.python
- ycmd
