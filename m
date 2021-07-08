From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.shellingham: 1.3.2 -> 1.4.0
Date: Thu, 08 Jul 2021 23:07:18 +0000
Message-ID: <129628.c876799427@nixpkgs.nixlore.dev>
In-Reply-To: <129628@nixpkgs.nixlore.dev>
References: <129628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129628#issuecomment-876799427
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 129628` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages failed to build and already failed to build on hydra master:

- esphome: log was empty
- lexicon: log was empty
- markdown-anki-decks: log was empty
- platformio: log was empty
- python38Packages.authcaptureproxy: log was empty
- python38Packages.gradient: log was empty
- python38Packages.pathy: log was empty
- python38Packages.spacy: log was empty
- python38Packages.spacy-transformers: log was empty
- staticjinja: log was empty
- python38Packages.teslajsonpy: log was empty
- python38Packages.textacy: log was empty
- python38Packages.toggl-cli: log was empty
- python38Packages.tvdb_api: log was empty
- python38Packages.typer: log was empty
- python39Packages.authcaptureproxy: log was empty
- python39Packages.gradient: log was empty
- python39Packages.staticjinja: log was empty
- python39Packages.teslajsonpy: log was empty
- python39Packages.tvdb_api: log was empty
- python39Packages.typer: log was empty

  1 package failed to build and are new build failure:

- (python38Packages.staticjinja): log was empty

46 packages built:

- cmake-language-server
- cryptop
- doitlive
- home-assistant
- jrnl
- python38Packages.aioeafm
- python38Packages.aiomodernforms
- python38Packages.aria2p
- python38Packages.backoff
- python38Packages.censys
- python38Packages.click-completion
- python38Packages.hypothesis-auto
- python38Packages.myjwt
- python38Packages.poetry
- python38Packages.pyairnow
- python38Packages.pysnow
- python38Packages.pysychonaut
- python38Packages.python-miio
- python38Packages.questionary
- python38Packages.requests-cache
- python38Packages.shellingham
- python38Packages.toonapi
- python38Packages.url-normalize
- python38Packages.wled
- python38Packages.yalesmartalarmclient
- python39Packages.aioeafm
- python39Packages.aiomodernforms
- python39Packages.backoff
- python39Packages.censys
- python39Packages.click-completion
- python39Packages.hypothesis-auto
- python39Packages.myjwt
- python39Packages.poetry
- python39Packages.pyairnow
- python39Packages.pysnow
- python39Packages.pysychonaut
- python39Packages.python-miio
- python39Packages.questionary
- python39Packages.requests-cache
- python39Packages.shellingham
- python39Packages.toonapi
- python39Packages.url-normalize
- python39Packages.wled
- python39Packages.yalesmartalarmclient
- theharvester
- tvnamer
