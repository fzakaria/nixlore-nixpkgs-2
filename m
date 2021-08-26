From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyaml: 20.4.0 -> 21.8.3
Date: Thu, 26 Aug 2021 12:38:25 +0000
Message-ID: <135680.c906371133@nixpkgs.nixlore.dev>
In-Reply-To: <135680@nixpkgs.nixlore.dev>
References: <135680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135680#issuecomment-906371133
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 135680` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

11 packages marked as broken and skipped:

- markdown-anki-decks
- python38Packages.optuna
- python38Packages.pathy
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.optuna
- python39Packages.pathy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  6 packages failed to build and already failed to build on hydra master:

- buildbot-full: log was empty
- buildbot-ui: log was empty
- python38Packages.buildbot-full: log was empty
- python38Packages.buildbot-ui: log was empty
- python38Packages.scikit-optimize: log was empty
- python39Packages.scikit-optimize: log was empty

  2 packages failed to build and are new build failures:

- (python39Packages.buildbot-full): log was empty
- (python39Packages.buildbot-ui): log was empty

40 packages built:

- archivy
- buildbot (python39Packages.buildbot)
- passExtensions.pass-import
- pleroma-bot
- python38Packages.buildbot
- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.flower
- python38Packages.gensim
- python38Packages.moto
- python38Packages.pyaml
- python38Packages.python-frontmatter
- python38Packages.slack-sdk
- python38Packages.smart-open
- python38Packages.tensorboardx
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.flower
- python39Packages.gensim
- python39Packages.moto
- python39Packages.pyaml
- python39Packages.python-frontmatter
- python39Packages.slack-sdk
- python39Packages.smart-open
- python39Packages.tensorboardx
- snakemake
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
- tts
