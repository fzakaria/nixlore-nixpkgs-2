From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.faker: 4.18.0 -> 5.5.1
Date: Thu, 14 Jan 2021 08:55:37 +0000
Message-ID: <109269.c760039263@nixpkgs.nixlore.dev>
In-Reply-To: <109269@nixpkgs.nixlore.dev>
References: <109269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109269#issuecomment-760039263
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When building only python packages this is the result:

Result of `nixpkgs-review pr 109269` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- python37Packages.rl-coach
- python37Packages.skein
- python37Packages.zake
- python38Packages.rl-coach
- python38Packages.skein
- python38Packages.zake
- python39Packages.skein
- python39Packages.zake

  12 packages failed to build:

- python37Packages.foundationdb60
- python37Packages.foundationdb61
- python37Packages.pylint-django
- python37Packages.slither-analyzer
- python38Packages.foundationdb60
- python38Packages.foundationdb61
- python38Packages.pylint-django
- python38Packages.slither-analyzer
- python39Packages.django_silk
- python39Packages.foundationdb60
- python39Packages.foundationdb61
- python39Packages.slither-analyzer

  95 packages built:

- python37Packages.Quandl (python37Packages.quandl)
- python37Packages.afdko
- python37Packages.booleanoperations
- python37Packages.cnvkit
- python37Packages.defcon
- python37Packages.django_extensions
- python37Packages.django_silk
- python37Packages.factory_boy
- python37Packages.faker
- python37Packages.flask-restx
- python37Packages.fontmath
- python37Packages.fontparts
- python37Packages.fontpens
- python37Packages.fonttools
- python37Packages.foundationdb51
- python37Packages.foundationdb52
- python37Packages.hyperkitty
- python37Packages.kazoo
- python37Packages.mailman-web
- python37Packages.minio
- python37Packages.monosat
- python37Packages.mutatormath
- python37Packages.nototools
- python37Packages.psautohint
- python37Packages.pytest-factoryboy
- python37Packages.pytest-randomly
- python37Packages.qiskit
- python37Packages.qiskit-aqua
- python37Packages.rpy2
- python37Packages.scrapy-fake-useragent
- python37Packages.sslyze
- python37Packages.tld
- python37Packages.toggl-cli
- python37Packages.ufoprocessor
- python38Packages.Quandl (python38Packages.quandl)
- python38Packages.afdko
- python38Packages.booleanoperations
- python38Packages.cnvkit
- python38Packages.defcon
- python38Packages.django_extensions
- python38Packages.django_silk
- python38Packages.factory_boy
- python38Packages.faker
- python38Packages.flask-restx
- python38Packages.fontmath
- python38Packages.fontparts
- python38Packages.fontpens
- python38Packages.fonttools
- python38Packages.foundationdb51
- python38Packages.foundationdb52
- python38Packages.hyperkitty
- python38Packages.kazoo
- python38Packages.mailman-web
- python38Packages.minio
- python38Packages.monosat
- python38Packages.mutatormath
- python38Packages.nototools
- python38Packages.psautohint
- python38Packages.pytest-factoryboy
- python38Packages.pytest-randomly
- python38Packages.qiskit
- python38Packages.qiskit-aqua
- python38Packages.rpy2
- python38Packages.scrapy-fake-useragent
- python38Packages.sslyze
- python38Packages.tld
- python38Packages.toggl-cli
- python38Packages.ufoprocessor
- python39Packages.afdko
- python39Packages.booleanoperations
- python39Packages.defcon
- python39Packages.django_extensions
- python39Packages.factory_boy
- python39Packages.faker
- python39Packages.flask-restx
- python39Packages.fontmath
- python39Packages.fontparts
- python39Packages.fontpens
- python39Packages.fonttools
- python39Packages.foundationdb51
- python39Packages.foundationdb52
- python39Packages.hyperkitty
- python39Packages.kazoo
- python39Packages.mailman-web
- python39Packages.minio
- python39Packages.monosat
- python39Packages.mutatormath
- python39Packages.nototools
- python39Packages.psautohint
- python39Packages.pytest-factoryboy
- python39Packages.pytest-randomly
- python39Packages.scrapy-fake-useragent
- python39Packages.sslyze
- python39Packages.tld
- python39Packages.ufoprocessor
