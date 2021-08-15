From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tzlocal: 2.1 -> 3.0
Date: Sun, 15 Aug 2021 12:27:22 +0000
Message-ID: <134052.c899043105@nixpkgs.nixlore.dev>
In-Reply-To: <134052@nixpkgs.nixlore.dev>
References: <134052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134052#issuecomment-899043105
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134052` at 2c7d31ca run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- invoice2data

  25 packages failed to build:

- aws-sam-cli <https://gist.github.com/cefe20eabd2a54f86d7ae66f2036c1ba>
- calendar-cli <https://gist.github.com/7840ac379fa6648ea504fce5c0b23cc9>
- csvs-to-sqlite <https://gist.github.com/1e3dcb00c886744d642117aebe4dced5> (python39Packages.csvs-to-sqlite)
- flexget <https://gist.github.com/6cc2cb69bf0e1af11953f6cf1ec7362b>
- home-assistant <https://gist.github.com/fb2fc439d944173be2ba1f76f1a9ab10>
- jrnl <https://gist.github.com/1fd3633c47e1c06b1200193faff8edd2>
- python38Packages.APScheduler <https://gist.github.com/99d27fad907f00a9c43608cf698ea454>
- python38Packages.apache-airflow <https://gist.github.com/1c0f0a72b7125fbc482a07254db2ffed>
- python38Packages.caldav <https://gist.github.com/7f6b2795272b8ebf0881658437f5c131>
- python38Packages.clickhouse-driver <https://gist.github.com/3ff91a27bac1c77568fc07f5931d0063>
- python38Packages.csvs-to-sqlite <https://gist.github.com/1bdabf18c70e1acebb21178f74fd95f3>
- python38Packages.graphite_api <https://gist.github.com/a5b8c5aef63ffcbc1160f4387bf53af5>
- python38Packages.influxgraph <https://gist.github.com/c8673ef9cf76d16a0495e73d767ddd53>
- python38Packages.python-telegram-bot <https://gist.github.com/4a7792222a50930fbb22050c61efec84>
- python38Packages.tasklib <https://gist.github.com/5c1b48effddb6107c379e5e29edca55f>
- python39Packages.APScheduler <https://gist.github.com/cc8daf4543fbbbf12efe6a552ba3cdad>
- python39Packages.apache-airflow <https://gist.github.com/758da97333473c99d496ba31e5a7504e>
- python39Packages.caldav <https://gist.github.com/16bd0800d3b2a1ba4c1921023adc4ca1>
- python39Packages.clickhouse-driver <https://gist.github.com/2b81b9da05c69ac111fd0d860e9b2a1d>
- python39Packages.graphite_api <https://gist.github.com/1faa2e5946fff65c3afdf38bcacdf97d>
- python39Packages.influxgraph <https://gist.github.com/2623d56c47d3d1dd338f16593e9d7188>
- python39Packages.python-telegram-bot <https://gist.github.com/cf083b23ce7bec8d896c73e56d27ee2d>
- python39Packages.tasklib <https://gist.github.com/b2511fadf92d6cc339e0bc3d64a67bac>
- vit <https://gist.github.com/244fb1614dcb44f16413da0f39c35726>
- vorta <https://gist.github.com/023f08a4549895436b6cff96ae28f123>

  1 package skipped due to time constraints:

- apache-airflow

  66 packages built successfully:

- archivebox
- aws-google-auth
- backblaze-b2
- esphome
- home-assistant-cli
- khal
- nextinspace
- opsdroid
- privacyidea
- pykms
- python38Packages.aio-georss-client
- python38Packages.aio-georss-gdacs
- python38Packages.aioimaplib
- python38Packages.croniter
- python38Packages.dateparser
- python38Packages.delorean
- python38Packages.exchangelib
- python38Packages.flask-common
- python38Packages.georss-client
- python38Packages.georss-generic-client
- python38Packages.georss-ign-sismologia-client
- python38Packages.georss-ingv-centro-nazionale-terremoti-client
- python38Packages.georss-nrcan-earthquakes-client
- python38Packages.georss-qld-bushfire-alert-client
- python38Packages.georss-tfs-incidents-client
- python38Packages.georss-wa-dfes-client
- python38Packages.maya
- python38Packages.micloud
- python38Packages.py3status
- python38Packages.pycron
- python38Packages.pyicloud
- python38Packages.python-binance
- python38Packages.python-miio
- python38Packages.rpy2
- python38Packages.secure
- python38Packages.tzlocal
- python39Packages.aio-georss-client
- python39Packages.aio-georss-gdacs
- python39Packages.aioimaplib
- python39Packages.croniter
- python39Packages.dateparser
- python39Packages.delorean
- python39Packages.exchangelib
- python39Packages.flask-common
- python39Packages.georss-client
- python39Packages.georss-generic-client
- python39Packages.georss-ign-sismologia-client
- python39Packages.georss-ingv-centro-nazionale-terremoti-client
- python39Packages.georss-nrcan-earthquakes-client
- python39Packages.georss-qld-bushfire-alert-client
- python39Packages.georss-tfs-incidents-client
- python39Packages.georss-wa-dfes-client
- python39Packages.maya
- python39Packages.micloud
- python39Packages.py3status
- python39Packages.pycron
- python39Packages.pyicloud
- python39Packages.python-binance
- python39Packages.python-miio
- python39Packages.rpy2
- python39Packages.secure
- python39Packages.tzlocal
- safeeyes
- streamlit
- webmacs
- zulip-term

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 134052` at 2c7d31ca run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- invoice2data

  25 packages failed to build:

- aws-sam-cli <https://gist.github.com/e37ea7c6ba2bedb35cf6ef459d7b28d9>
- calendar-cli <https://gist.github.com/9bf455f11fc22796d243fc9208dfdc32>
- csvs-to-sqlite <https://gist.github.com/55660a640adf072d3351dde794e5652d> (python39Packages.csvs-to-sqlite)
- flexget <https://gist.github.com/d8355474ce69a4c7c95c7a5203233849>
- home-assistant <https://gist.github.com/4df1abeebdacfaa44ac8757e2f6fe288>
- jrnl <https://gist.github.com/87cff87e3854fda6d9d51fc5bd7c836b>
- python38Packages.APScheduler <https://gist.github.com/e1bcd3b455cfdd1c4b6a528084d59c7c>
- python38Packages.apache-airflow <https://gist.github.com/e751b8ba4387b52a3996ee023c85a231>
- python38Packages.caldav <https://gist.github.com/7715e3b8ab0f589a2992718ba59e88fe>
- python38Packages.clickhouse-driver <https://gist.github.com/cf4df7035fde387e350cd4e3973c0348>
- python38Packages.csvs-to-sqlite <https://gist.github.com/e6f7dc3e102829ed1813c3a87eedc0c2>
- python38Packages.graphite_api <https://gist.github.com/059fd02c2044b9390c42bd99a4bbd28d>
- python38Packages.influxgraph <https://gist.github.com/a57000134b32ee0cc8715e0bd5fbcbdc>
- python38Packages.python-telegram-bot <https://gist.github.com/ae487373492f9a7e2f7b887c344ab9a3>
- python38Packages.tasklib <https://gist.github.com/4917cfa9069f900d754cc05c4ac51bbc>
- python39Packages.APScheduler <https://gist.github.com/0d68e818f741ee61bf984d0e234b10c8>
- python39Packages.apache-airflow <https://gist.github.com/ec1c17e0f9629da68c5978de63e79a30>
- python39Packages.caldav <https://gist.github.com/cd22e83bb85fb72e4587f80638420f21>
- python39Packages.clickhouse-driver <https://gist.github.com/395f1ebc94f461bdba02b542a167d3d5>
- python39Packages.graphite_api <https://gist.github.com/ed9afb94671c596402b5e301431c7d35>
- python39Packages.influxgraph <https://gist.github.com/f0203a899d88f11760abd7e57e09fd01>
- python39Packages.python-telegram-bot <https://gist.github.com/08cba2b711678abbd014045bf8d12973>
- python39Packages.tasklib <https://gist.github.com/9e41da0f5937c66dfa829dd79fc54f4a>
- vit <https://gist.github.com/e9eb0f689389f0f986653eb5b92c8c7f>
- vorta <https://gist.github.com/0773c554170285f5ebddcc1c74c0dbcc>

  3 packages skipped due to time constraints:

- apache-airflow
- sage
- sageWithDoc

  67 packages built successfully:

- archivebox
- aws-google-auth
- backblaze-b2
- esphome
- home-assistant-cli
- khal
- nextinspace
- opsdroid
- paperless
- privacyidea
- pykms
- python38Packages.aio-georss-client
- python38Packages.aio-georss-gdacs
- python38Packages.aioimaplib
- python38Packages.croniter
- python38Packages.dateparser
- python38Packages.delorean
- python38Packages.exchangelib
- python38Packages.flask-common
- python38Packages.georss-client
- python38Packages.georss-generic-client
- python38Packages.georss-ign-sismologia-client
- python38Packages.georss-ingv-centro-nazionale-terremoti-client
- python38Packages.georss-nrcan-earthquakes-client
- python38Packages.georss-qld-bushfire-alert-client
- python38Packages.georss-tfs-incidents-client
- python38Packages.georss-wa-dfes-client
- python38Packages.maya
- python38Packages.micloud
- python38Packages.py3status
- python38Packages.pycron
- python38Packages.pyicloud
- python38Packages.python-binance
- python38Packages.python-miio
- python38Packages.rpy2
- python38Packages.secure
- python38Packages.tzlocal
- python39Packages.aio-georss-client
- python39Packages.aio-georss-gdacs
- python39Packages.aioimaplib
- python39Packages.croniter
- python39Packages.dateparser
- python39Packages.delorean
- python39Packages.exchangelib
- python39Packages.flask-common
- python39Packages.georss-client
- python39Packages.georss-generic-client
- python39Packages.georss-ign-sismologia-client
- python39Packages.georss-ingv-centro-nazionale-terremoti-client
- python39Packages.georss-nrcan-earthquakes-client
- python39Packages.georss-qld-bushfire-alert-client
- python39Packages.georss-tfs-incidents-client
- python39Packages.georss-wa-dfes-client
- python39Packages.maya
- python39Packages.micloud
- python39Packages.py3status
- python39Packages.pycron
- python39Packages.pyicloud
- python39Packages.python-binance
- python39Packages.python-miio
- python39Packages.rpy2
- python39Packages.secure
- python39Packages.tzlocal
- safeeyes
- streamlit
- webmacs
- zulip-term

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
