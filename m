From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] awscli: 1.19.22 -> 1.19.24
Date: Wed, 10 Mar 2021 22:42:33 +0000
Message-ID: <115776.c796253192@nixpkgs.nixlore.dev>
In-Reply-To: <115776@nixpkgs.nixlore.dev>
References: <115776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115776#issuecomment-796253192
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115776` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

8 packages marked as broken and skipped:

- awsebcli
- mlflow-server
- python38Packages.flower
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.flower
- python39Packages.geopandas
- python39Packages.osmnx

  6 packages failed to build and already failed to build on hydra master:

- dvc-with-remotes: log was empty
- python38Packages.cartopy: log was empty
- python38Packages.gradient: log was empty
- python38Packages.snowflake-connector-python: log was empty
- python38Packages.snowflake-sqlalchemy: log was empty
- python39Packages.cartopy: log was empty

114 packages built:

- aws-adfs (python38Packages.aws-adfs)
- aws-google-auth
- aws-mfa
- aws-sam-cli
- awscli
- awslogs
- barman
- bash-my-aws
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- certbot-full
- checkov
- cloud-custodian
- credstash (python38Packages.credstash)
- deja-dup
- duplicity
- duply
- elasticsearch-curator
- git-remote-codecommit
- home-assistant
- iceshelf
- lexicon
- luigi
- mapproxy
- python38Packages.aiobotocore
- python38Packages.aws-sam-translator
- python38Packages.aws-xray-sdk
- python38Packages.boto3
- python38Packages.botocore
- python38Packages.celery
- python38Packages.certbot-dns-route53
- python38Packages.cfn-lint
- python38Packages.chalice
- python38Packages.django-anymail
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.ec2instanceconnectcli
- python38Packages.fiona
- python38Packages.flowlogs_reader
- python38Packages.fs-s3fs
- python38Packages.gensim
- python38Packages.hass-nabucasa
- python38Packages.kombu
- python38Packages.labelbox
- python38Packages.mapbox
- python38Packages.moto
- python38Packages.pycognito
- python38Packages.pynamodb
- python38Packages.rasterio
- python38Packages.s3fs
- python38Packages.s3transfer
- python38Packages.sapi-python-client
- python38Packages.scrapy
- python38Packages.scrapy-deltafetch
- python38Packages.scrapy-fake-useragent
- python38Packages.scrapy-splash
- python38Packages.serverlessrepo
- python38Packages.slack-sdk
- python38Packages.slicedimage
- python38Packages.smart_open
- python38Packages.tensorboardx
- python38Packages.warrant
- python39Packages.aiobotocore
- python39Packages.aws-adfs
- python39Packages.aws-sam-translator
- python39Packages.aws-xray-sdk
- python39Packages.boto3
- python39Packages.botocore
- python39Packages.celery
- python39Packages.certbot-dns-route53
- python39Packages.cfn-lint
- python39Packages.chalice
- python39Packages.credstash
- python39Packages.django-anymail
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.ec2instanceconnectcli
- python39Packages.fiona
- python39Packages.flowlogs_reader
- python39Packages.fs-s3fs
- python39Packages.hass-nabucasa
- python39Packages.kombu
- python39Packages.mapbox
- python39Packages.moto
- python39Packages.pycognito
- python39Packages.pynamodb
- python39Packages.rasterio
- python39Packages.s3fs
- python39Packages.s3transfer
- python39Packages.sapi-python-client
- python39Packages.scrapy
- python39Packages.scrapy-deltafetch
- python39Packages.scrapy-fake-useragent
- python39Packages.scrapy-splash
- python39Packages.serverlessrepo
- python39Packages.slack-sdk
- python39Packages.slicedimage
- python39Packages.tensorboardx
- python39Packages.warrant
- s3bro
- s4cmd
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
- ssm-session-manager-plugin
- streamlit
