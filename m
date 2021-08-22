From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.python-lsp-server: make some dependencies optional
Date: Sun, 22 Aug 2021 18:21:39 +0000
Message-ID: <135276.c903309818@nixpkgs.nixlore.dev>
In-Reply-To: <135276@nixpkgs.nixlore.dev>
References: <135276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135276#issuecomment-903309818
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 135276` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- cq-editor: log was empty

13 packages built:

- python38Packages.pyls-flake8
- python38Packages.pyls-isort
- python38Packages.pyls-spyder
- python38Packages.pylsp-mypy
- python38Packages.python-lsp-black
- python38Packages.python-lsp-server
- python38Packages.spyder
- python39Packages.pyls-flake8
- python39Packages.pyls-isort
- python39Packages.pyls-spyder
- python39Packages.pylsp-mypy
- python39Packages.python-lsp-black
- python39Packages.python-lsp-server
