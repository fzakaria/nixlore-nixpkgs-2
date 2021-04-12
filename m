From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.sqlalchemy: 1.3.23 -> 1.4.7
Date: Mon, 12 Apr 2021 16:01:15 +0000
Message-ID: <119232.c817931026@nixpkgs.nixlore.dev>
In-Reply-To: <119232@nixpkgs.nixlore.dev>
References: <119232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119232#issuecomment-817931026
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119232` at c1e48960 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  148 packages marked as broken and skipped:

- bareos
- belle-sip
- bonfire
- cassandra_2_1
- cassandra_2_2
- couchdb
- cvc4
- expliot
- gnuradio3_7
- gnuradio3_7Packages.ais
- ...

  111 packages failed to build:

- cum <https://gist.github.com/01071a8bfd6bed498cef06f4c7151f90>
- jre8 <https://gist.github.com/4a89ce0f2bdcde9250322fc51de9ca6c> (jre8_headless)
- mailman <https://gist.github.com/79464e48eead70fdcd6bbd5e54a20a9d>
- mautrix-telegram <https://gist.github.com/2bc9b9d17036c67bd7c749a543fa5868>
- pyCA <https://gist.github.com/f477c581c87c966b375434b50960566c>
- python38Packages.ColanderAlchemy <https://gist.github.com/544dde7a78676ca299e96acf393f0b55>
- python38Packages.agate-sql <https://gist.github.com/685e42c75b38ad86856844565a06309d>
- python38Packages.aiohomekit <https://gist.github.com/df2fbdc9879280b15be5801754307849>
- python38Packages.alembic <https://gist.github.com/1a14fd2d05eae9a5cfe167f9fad20d45>
- python38Packages.azure-core <https://gist.github.com/761c10ec21a02ce38860ec83a4f81cf0>
- python38Packages.azure-storage-blob <https://gist.github.com/0da718e2a19c501e026d72cb07138ebe>
- python38Packages.backoff <https://gist.github.com/23def49c75038aaa8f1c07217070ddb3>
- python38Packages.crate <https://gist.github.com/be948cb313e1643615e50c42ea845a1d>
- python38Packages.factory_boy <https://gist.github.com/2690f02f3f45e1066ade4259f63e3eb8>
- python38Packages.flask-appbuilder <https://gist.github.com/b6add0c914f3d44e41f888963fe990e9>
- python38Packages.flask_migrate <https://gist.github.com/fa04747035dcd7b9826cb89b57d1e948>
- python38Packages.flask_sqlalchemy <https://gist.github.com/55c6cdaf8c1a92ad3bd445fd4aaea412>
- python38Packages.fonttools <https://gist.github.com/09a7321847c513d1a8d7d4ceecb6692a>
- python38Packages.geoalchemy2 <https://gist.github.com/8c13fc07c61ea88fd32794d6b5d3ca0a>
- python38Packages.google-api-core <https://gist.github.com/b618d966f47088272ebb4ba794d71b61>
- python38Packages.google-api-python-client <https://gist.github.com/4f02578dc31f815e9a26defe146f6974>
- python38Packages.google-auth <https://gist.github.com/28d499f7be5c0f832253fe1c177c3053>
- python38Packages.google-auth-httplib2 <https://gist.github.com/34a3bf082336bfa23be9908c7abb4ad2>
- python38Packages.google-auth-oauthlib <https://gist.github.com/2ba09a5735e5eca48b15b8cb9492d621>
- python38Packages.google-cloud-core <https://gist.github.com/1af3270306b30551e27edeaf7fc8c3ec>
- python38Packages.google-cloud-iam <https://gist.github.com/8f83f334ae43035597a35a68de498a92>
- python38Packages.google-cloud-kms <https://gist.github.com/0e51cd83c12800d7ed0d131d3fc759bf>
- python38Packages.google-cloud-storage <https://gist.github.com/cd28eb0f96d4d217d0f84af0baa2536a>
- python38Packages.google-cloud-testutils <https://gist.github.com/b88288f2868c06d8f4c4f1b3d7c25998>
- python38Packages.google-resumable-media <https://gist.github.com/6ae41d64606cd151093ac7bf84ba9266>
- python38Packages.httplib2 <https://gist.github.com/42a936fe9907256a9e373adf5331ef04>
- python38Packages.httpretty <https://gist.github.com/106be5b4788924df3ce5f4046f932cef>
- python38Packages.imdbpy <https://gist.github.com/42f2ca137caade7d87c3630fcf70c112>
- python38Packages.mailman <https://gist.github.com/0e0bc4c545ab1fb7babc1d5e9de84292>
- python38Packages.mailman-hyperkitty <https://gist.github.com/afc818039d36cebd6f9c666b0028587d>
- python38Packages.marshmallow-sqlalchemy <https://gist.github.com/70ebcd64393c0182adcadedc3996cf72>
- python38Packages.msrest <https://gist.github.com/4586b5f8287b1ed107bb9a1793754c26>
- python38Packages.nplusone <https://gist.github.com/cff0e8cd74dbc0eb22ad07b21648602d>
- python38Packages.oauth2client <https://gist.github.com/d548ceb926881f6afd6aaed8d0d3894f>
- python38Packages.pecan <https://gist.github.com/3ede41c89ea2dc9e0b571d72752e75e2>
- python38Packages.poetry <https://gist.github.com/df53c414659ddfd55dca76eef9af67a1>
- python38Packages.pymysqlsa <https://gist.github.com/0477fccd3b677d703513813345496b9c>
- python38Packages.pytest-factoryboy <https://gist.github.com/4f9addb403672f315be59c1736f5b1a9>
- python38Packages.pytest-randomly <https://gist.github.com/ae43ee16396e5f0f4f4295d5dc47ef3f>
- python38Packages.rich <https://gist.github.com/bfc42813425a11fdd05fbff3cc0a000b>
- python38Packages.snowflake-connector-python <https://gist.github.com/e7c5c8193e0dbeeab214a17507283a1b>
- python38Packages.snowflake-sqlalchemy <https://gist.github.com/8a970dfad92e68e7255abc5ffb21b87e>
- python38Packages.sopel <https://gist.github.com/53454cb48b4256f8b81b316f3b3ef4d1>
- python38Packages.sqlalchemy-citext <https://gist.github.com/d3592e55fe7de523b3ef2942888d3df1>
- python38Packages.sqlalchemy-i18n <https://gist.github.com/606260d8c1b1e3ccc5b30f8c9c572be0>
- python38Packages.sqlalchemy-utils <https://gist.github.com/077f3980d3d25b2e36553b9721fd7b29>
- python38Packages.sqlsoup <https://gist.github.com/3c774ab4439f0f5b6de3b9b577faea27>
- python38Packages.telethon-session-sqlalchemy <https://gist.github.com/e4fcf48f289c8119d4f031f9251107a2>
- python38Packages.tld <https://gist.github.com/d7fd728b483f967e511ca92b0a5b1671>
- python38Packages.wled <https://gist.github.com/6c3e6472922d5e2c5d10905440761837>
- python39Packages.ColanderAlchemy <https://gist.github.com/6c2a95a42e5aa0b00e44f5cbd99a5061>
- python39Packages.Quandl <https://gist.github.com/3c9a2abecc3fda73e992bcd880725358> (python39Packages.quandl)
- python39Packages.agate-sql <https://gist.github.com/e9c4bc0f762e4485be340e24bd00af80>
- python39Packages.alembic <https://gist.github.com/2e1b005bb978e9f0d0d9330fe2be74f8>
- python39Packages.azure-core <https://gist.github.com/485d7ffceb905d9d5ff68d7d68799876>
- python39Packages.azure-storage-blob <https://gist.github.com/0633f1dd0ab39318c7caac29f3b1233e>
- python39Packages.buildbot <https://gist.github.com/ed53a6ec40a8d4258114b775f0f814ff>
- python39Packages.buildbot-full <https://gist.github.com/b1c6a48144922958bc1008054d5c1eee>
- python39Packages.buildbot-ui <https://gist.github.com/6cfe0f01915fa596d55296b33a41419a>
- python39Packages.crate <https://gist.github.com/d29bccc16ff7f49cecac7f12a7ffdc9f>
- python39Packages.factory_boy <https://gist.github.com/806a92c698a9cc4febacf688211d6abf>
- python39Packages.flask-appbuilder <https://gist.github.com/f7c307bbc157fab2a5cde6568516288b>
- python39Packages.flask_sqlalchemy <https://gist.github.com/64851dfed09a16adde23c956763afc00>
- python39Packages.geoalchemy2 <https://gist.github.com/d3e738b67ba2052e9aa338183c0e7d6e>
- python39Packages.google-api-core <https://gist.github.com/37b4a767d3232f6cc0f9fe983496f0f6>
- python39Packages.google-api-python-client <https://gist.github.com/d0149e8f1683b0a58227886d1cdc1579>
- python39Packages.google-auth <https://gist.github.com/d93c0a5dc610a32260c78cab2b223723>
- python39Packages.google-auth-httplib2 <https://gist.github.com/1e918d8d0a35ff75324fad712e29e7b6>
- python39Packages.google-auth-oauthlib <https://gist.github.com/729320d4fd1121a4f5b2c98449e3b6a1>
- python39Packages.holoviews <https://gist.github.com/d6723444287cc22a260b07902ef6eed9>
- python39Packages.httplib2 <https://gist.github.com/4fd42f71ea08c5022f7da7063b00389d>
- python39Packages.httpretty <https://gist.github.com/6a349f43784ede809622286652b4ecff>
- python39Packages.huggingface-hub <https://gist.github.com/1f4d5b823667c96debe5879aa79d0b3a>
- python39Packages.hvplot <https://gist.github.com/e04d31dcb235c20d5735f6988473cca4>
- python39Packages.imdbpy <https://gist.github.com/12e2f7c8df361e7ab90888766a99c658>
- python39Packages.mailman <https://gist.github.com/e7974faa76dbc4166d951033397bc913>
- python39Packages.marshmallow-sqlalchemy <https://gist.github.com/d27d3af52eacc44ffe6f46aa569269ef>
- python39Packages.msrest <https://gist.github.com/bde3f79739f7a46303ee0d7ccf2a5196>
- python39Packages.oauth2client <https://gist.github.com/d9097bfebe9c3174b7ebf5183211db84>
- python39Packages.panel <https://gist.github.com/9c7d6d739f6a77242f318e750066af53>
- python39Packages.parfive <https://gist.github.com/f42f6895e9d18894f95d0d1abf58f30e>
- python39Packages.pecan <https://gist.github.com/020bbb56e5005df38d86f5f60a77223a>
- python39Packages.poetry <https://gist.github.com/04df1534afceb22310af3764dbd2ff3d>
- python39Packages.pymysqlsa <https://gist.github.com/8a9f694b18639679aeb9bf6b4ff97d9c>
- python39Packages.pytest-factoryboy <https://gist.github.com/f19b522af21f7b7f09cf2ab266dc49b7>
- python39Packages.pytest-randomly <https://gist.github.com/508a38a32adc5c3b8caf740391877ac8>
- python39Packages.rich <https://gist.github.com/e08e9f5083e503a266ede768e6caf34c>
- python39Packages.snowflake-connector-python <https://gist.github.com/2d58cc392014d9e76bd1c160ab9fed97>
- python39Packages.snowflake-sqlalchemy <https://gist.github.com/688880ecade5be54f7568302fffa655e>
- python39Packages.sqlalchemy-citext <https://gist.github.com/b6b5858f1889a44a86c7e9ebc613264b>
- python39Packages.sqlalchemy-i18n <https://gist.github.com/033ce54bf50fc85ea8f09a621455a29e>
- python39Packages.sqlalchemy-utils <https://gist.github.com/14fe4277bed10c52d65fd9512d051442>
- python39Packages.sqlalchemy_migrate <https://gist.github.com/396ea9ef3f31e3caff719b785246f452>
- python39Packages.sqlsoup <https://gist.github.com/70774ad3c1c3c37e284d538898be144f>
- python39Packages.tablib <https://gist.github.com/39916e8fe01d4d7e0c1b982372450bc5>
- python39Packages.tld <https://gist.github.com/c1d7566784e75c421c8b14fa0fe8e9bd>
- python39Packages.tqdm <https://gist.github.com/6e57a5d7675153d121858ff0098bdb52>
- sourcehut.buildsrht <https://gist.github.com/d9fda27d5a8812c97851f160a850a312>
- sourcehut.dispatchsrht <https://gist.github.com/6d3c0aa97decaa43f675cd98e9b73c42>
- sourcehut.gitsrht <https://gist.github.com/d18dfbf34a104e43533bc0adcd7954f6>
- sourcehut.hgsrht <https://gist.github.com/e83d87662934a1405f6990045bd89d2a>
- sourcehut.hubsrht <https://gist.github.com/9010fd4c484bde2ee9d55150a439a75d>
- sourcehut.mansrht <https://gist.github.com/24e433adbaf7896a8a8e664775d49005>
- sourcehut.pastesrht <https://gist.github.com/20434412da7350757a8125174b7d9310>
- sourcehut.todosrht <https://gist.github.com/8a0b33bb16ff3a756fb09ac36ffea7dd>
- yokadi <https://gist.github.com/cbafb0a75f1567d6f980b5ba3a2c673d>

  970 packages skipped due to time constraints:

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

  34 packages built successfully:

- acd-cli
- anki
- ankisyncd
- python38Packages.aiocontextvars
- python38Packages.celery
- python38Packages.kombu
- python38Packages.mautrix (python38Packages.mautrix-appservice)
- python38Packages.pymodbus
- python38Packages.sqlalchemy
- python39Packages.aiocontextvars
- python39Packages.aioinflux
- python39Packages.apptools
- python39Packages.bkcharts
- python39Packages.csvs-to-sqlite
- python39Packages.drms
- python39Packages.flammkuchen
- python39Packages.influxdb
- python39Packages.kombu
- python39Packages.mautrix (python39Packages.mautrix-appservice)
- python39Packages.mplfinance
- python39Packages.pandas
- python39Packages.pandas-datareader
- python39Packages.partd
- python39Packages.ppscore
- python39Packages.pyezviz
- python39Packages.pytrends
- python39Packages.rapidfuzz
- python39Packages.seaborn
- python39Packages.sqlalchemy
- python39Packages.vega
- python39Packages.vega_datasets
- python39Packages.vidstab
- python39Packages.yfinance
- ytcc

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/sqlalchemy/default.nix:40:3:
```
   |
40 |   meta = with lib; {
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.

(Note from @rmcgibbo: this build was run before the PR was re-targetted to staging)
