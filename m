From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.sqlalchemy: 1.3.23 -> 1.4.13
Date: Wed, 05 May 2021 23:43:24 +0000
Message-ID: <121854.c833117762@nixpkgs.nixlore.dev>
In-Reply-To: <121854@nixpkgs.nixlore.dev>
References: <121854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121854#issuecomment-833117762
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121854` at 86657e88 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  107 packages marked as broken and skipped:

- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- couchdb
- gnuradio3_7
- gnuradio3_7Packages.ais
- gnuradio3_7Packages.gnuradio
- gnuradio3_7Packages.gsm
- gnuradio3_7Packages.limesdr
- ...

  19 packages failed to build:

- expliot <https://gist.github.com/f57b84bfddcfb1f74b84c2636907cc54>
- mailman <https://gist.github.com/3eb8b4abd3ae2ff5102ee2485f0612cb>
- python38Packages.databases <https://gist.github.com/fdd9ee8f48d303a9ceb58b074d235e21>
- python38Packages.mailman <https://gist.github.com/3f77c740472d82fe73bbadb69b442063>
- python38Packages.mailman-hyperkitty <https://gist.github.com/791566b3495f5f038c16b2b936c96ae8>
- python38Packages.marshmallow-sqlalchemy <https://gist.github.com/a399ce453b15fd28185ffb3c5066fd48>
- python38Packages.orm <https://gist.github.com/8a3194f87fff30ae9b0abc43cb71f22c>
- python38Packages.pecan <https://gist.github.com/8ef2de4c5062c84deb0eeefcc62e4cf4>
- python38Packages.pynetdicom <https://gist.github.com/309361af174ce5b257187755b98cfacd>
- python38Packages.snowflake-connector-python <https://gist.github.com/fa2e56db205f756babc64b250ad68a7d>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/dbc0e70bc14390c0fd932756ea7877fa>
- python38Packages.sqlsoup <https://gist.github.com/f1ea7a8fc06c19c6a189339ee47bc5ce>
- python39Packages.databases <https://gist.github.com/dd5d4487dc1cc78c8f5b8cad403d8c87>
- python39Packages.marshmallow-sqlalchemy <https://gist.github.com/6e92a095ccea8acfd8aaecbdaa5f49f3>
- python39Packages.orm <https://gist.github.com/d8e175347b2b1afec62527d871999f73>
- python39Packages.snowflake-connector-python <https://gist.github.com/37089787a7f8761e8f76ae566a72d5ee>
- python39Packages.snowflake-sqlalchemy <https://gist.github.com/97ea91fc2e316562b2293851e2dc8d6b>
- python39Packages.sqlsoup <https://gist.github.com/2e0ffb93c53573fe3914ba3bb569a92b>
- python39Packages.tablib <https://gist.github.com/718a6d05722c5fcd64152f01afc1d959>

  1118 packages skipped due to time constraints:

- DisnixWebService
- R
- abcl
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- alloy4
- ansible (ansible_2_10)
- ansible-lint (python38Packages.ansible-lint)
- ...

  129 packages built successfully:

- acd-cli
- anki
- ankisyncd
- cum
- jre8
- liberation_ttf (liberation_ttf_v2)
- mautrix-signal
- mautrix-telegram
- python38Packages.APScheduler
- python38Packages.ColanderAlchemy
- python38Packages.aiocontextvars
- python38Packages.alembic
- python38Packages.angr
- python38Packages.angrop
- python38Packages.azure-core
- python38Packages.azure-storage-blob
- python38Packages.backoff
- python38Packages.celery
- python38Packages.factory_boy
- python38Packages.flask_sqlalchemy
- python38Packages.fonttools
- python38Packages.geoalchemy2
- python38Packages.google-api-core
- python38Packages.google-api-python-client
- python38Packages.google-auth
- python38Packages.google-auth-httplib2
- python38Packages.google-auth-oauthlib
- python38Packages.google-cloud-core
- python38Packages.google-cloud-iam
- python38Packages.google-cloud-kms
- python38Packages.google-cloud-storage
- python38Packages.google-cloud-testutils
- python38Packages.google-resumable-media
- python38Packages.httplib2
- python38Packages.httpretty
- python38Packages.imdbpy
- python38Packages.kombu
- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python38Packages.msrest
- python38Packages.oauth2client
- python38Packages.poetry
- python38Packages.pymodbus
- python38Packages.pymysqlsa
- python38Packages.pytest-factoryboy
- python38Packages.pytest-randomly
- python38Packages.python-telegram-bot
- python38Packages.rich
- python38Packages.sqlalchemy
- python38Packages.sqlalchemy-citext
- python38Packages.sqlalchemy-i18n
- python38Packages.sqlalchemy-utils
- python38Packages.telethon-session-sqlalchemy
- python38Packages.tld
- python38Packages.wled
- python39Packages.APScheduler
- python39Packages.ColanderAlchemy
- python39Packages.Quandl (python39Packages.quandl)
- python39Packages.aiocontextvars
- python39Packages.aioinflux
- python39Packages.alembic
- python39Packages.angr
- python39Packages.angrop
- python39Packages.apptools
- python39Packages.azure-core
- python39Packages.azure-storage-blob
- python39Packages.bkcharts
- python39Packages.clevercsv
- python39Packages.csvs-to-sqlite
- python39Packages.drms
- python39Packages.factory_boy
- python39Packages.flammkuchen
- python39Packages.flask_sqlalchemy
- python39Packages.geoalchemy2
- python39Packages.google-api-core
- python39Packages.google-api-python-client
- python39Packages.google-auth
- python39Packages.google-auth-httplib2
- python39Packages.google-auth-oauthlib
- python39Packages.holoviews
- python39Packages.httplib2
- python39Packages.httpretty
- python39Packages.huggingface-hub
- python39Packages.imdbpy
- python39Packages.influxdb
- python39Packages.kombu
- python39Packages.mautrix (python39Packages.mautrix-appservice)
- python39Packages.mplfinance
- python39Packages.msrest
- python39Packages.oauth2client
- python39Packages.pandas
- python39Packages.pandas-datareader
- python39Packages.panel
- python39Packages.parfive
- python39Packages.partd
- python39Packages.poetry
- python39Packages.pyezviz
- python39Packages.pymysqlsa
- python39Packages.pynetdicom
- python39Packages.pytest-factoryboy
- python39Packages.pytest-randomly
- python39Packages.python-telegram-bot
- python39Packages.pytrends
- python39Packages.rapidfuzz
- python39Packages.rich
- python39Packages.seaborn
- python39Packages.sqlalchemy
- python39Packages.sqlalchemy-citext
- python39Packages.sqlalchemy-i18n
- python39Packages.sqlalchemy-utils
- python39Packages.telethon-session-sqlalchemy
- python39Packages.tld
- python39Packages.tqdm
- python39Packages.vega_datasets
- python39Packages.vidstab
- python39Packages.yfinance
- semiphemeral
- sourcehut.buildsrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht
- vorta
- yokadi
- ytcc

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sqlalchemy/default.nix:52:3:
```
   |
52 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
