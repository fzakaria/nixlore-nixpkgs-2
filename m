From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.factory_boy: 3.1.0 -> 3.2.0
Date: Wed, 13 Jan 2021 14:36:36 +0000
Message-ID: <109276.c759489448@nixpkgs.nixlore.dev>
In-Reply-To: <109276@nixpkgs.nixlore.dev>
References: <109276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109276#issuecomment-759489448
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109276` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

9 packages marked as broken and skipped:

- gscan2pdf
- mailman-web
- odpdown
- python37Packages.mailman-web
- python37Packages.toggl-cli
- python38Packages.mailman-web
- python38Packages.toggl-cli
- python39Packages.mailman-web
- python39Packages.toggl-cli

  70 packages failed to build and are new build failures:

- noto-fonts-emoji: log was empty
- photon: log was empty
- prospector: log was empty
- python37Packages.Quandl: log was empty
- (python37Packages.quandl): log was empty
- python37Packages.afdko: log was empty
- python37Packages.booleanoperations: log was empty
- python37Packages.defcon: log was empty
- python37Packages.django_extensions: log was empty
- python37Packages.django_silk: log was empty
- python37Packages.factory_boy: log https://termbin.com/bp2u4 <https://termbin.com/bp2u4>
- python37Packages.fontmath: log was empty
- python37Packages.fontparts: log was empty
- python37Packages.fontpens: log was empty
- python37Packages.fonttools: log was empty
- python37Packages.mutatormath: log was empty
- python37Packages.nototools: log was empty
- python37Packages.psautohint: log was empty
- python37Packages.pylint-django: log was empty
- python37Packages.pytest-factoryboy: log was empty
- python37Packages.pytest-randomly: log was empty
- python37Packages.qiskit: log was empty
- python37Packages.qiskit-aqua: log was empty
- python37Packages.tld: log was empty
- python37Packages.ufoprocessor: log was empty
- python38Packages.Quandl: log was empty
- (python38Packages.quandl): log was empty
- python38Packages.afdko: log was empty
- python38Packages.booleanoperations: log was empty
- python38Packages.defcon: log was empty
- python38Packages.django_extensions: log was empty
- python38Packages.django_silk: log was empty
- python38Packages.factory_boy: log https://termbin.com/k7zy <https://termbin.com/k7zy>
- python38Packages.fontmath: log was empty
- python38Packages.fontparts: log was empty
- python38Packages.fontpens: log was empty
- python38Packages.fonttools: log was empty
- python38Packages.mutatormath: log was empty
- python38Packages.nototools: log was empty
- python38Packages.psautohint: log was empty
- python38Packages.pylint-django: log was empty
- python38Packages.pytest-factoryboy: log was empty
- python38Packages.pytest-randomly: log was empty
- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aqua: log was empty
- python38Packages.tld: log was empty
- python38Packages.ufoprocessor: log was empty
- python39Packages.afdko: log was empty
- python39Packages.booleanoperations: log was empty
- python39Packages.defcon: log was empty
- python39Packages.django_extensions: log was empty
- python39Packages.django_silk: log was empty
- python39Packages.factory_boy: log https://termbin.com/uoco <https://termbin.com/uoco>
- python39Packages.fontmath: log was empty
- python39Packages.fontparts: log was empty
- python39Packages.fontpens: log was empty
- python39Packages.fonttools: log was empty
- python39Packages.mutatormath: log was empty
- python39Packages.nototools: log was empty
- python39Packages.psautohint: log was empty
- python39Packages.pytest-factoryboy: log was empty
- python39Packages.pytest-randomly: log was empty
- python39Packages.tld: log was empty
- python39Packages.ufoprocessor: log was empty
- rictydiminished-with-firacode: log was empty
- scfbuild: log was empty
- sourcehut.todosrht: log was empty
- visidata: log was empty
- xits-math: log was empty
- xquartz: log was empty
