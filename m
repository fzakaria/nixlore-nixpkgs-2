From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.mypy-boto3-builder: 4.12.0 -> 4.14.1
Date: Tue, 08 Jun 2021 08:23:12 +0000
Message-ID: <126162.c856566156@nixpkgs.nixlore.dev>
In-Reply-To: <126162@nixpkgs.nixlore.dev>
References: <126162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126162#issuecomment-856566156
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126162` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages marked as broken and skipped:

- awsebcli
- mlflow-server
- python38Packages.flower
- python38Packages.geopandas
- python38Packages.osmnx
- python39Packages.flower
- python39Packages.geopandas
- python39Packages.osmnx

  9 packages failed to build:

- lexicon
- python38Packages.scrapy
- python38Packages.scrapy-deltafetch
- python38Packages.scrapy-fake-useragent
- python38Packages.scrapy-splash
- python39Packages.scrapy
- python39Packages.scrapy-deltafetch
- python39Packages.scrapy-fake-useragent
- python39Packages.scrapy-splash

  137 packages built:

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
- dvc-with-remotes
- elasticsearch-curator
- git-remote-codecommit
- home-assistant
- iceshelf
- luigi
- mapproxy
- nimbo
- nixops
- python38Packages.aiobotocore
- python38Packages.aws-sam-translator
- python38Packages.aws-xray-sdk
- python38Packages.boto3
- python38Packages.botocore
- python38Packages.cartopy
- python38Packages.celery
- python38Packages.certbot-dns-route53
- python38Packages.cfn-lint
- python38Packages.chalice
- python38Packages.dependency-injector
- python38Packages.django-anymail
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.ec2instanceconnectcli
- python38Packages.fiona
- python38Packages.flowlogs_reader
- python38Packages.fs-s3fs
- python38Packages.gensim
- python38Packages.gradient
- python38Packages.hass-nabucasa
- python38Packages.itemloaders
- python38Packages.kombu
- python38Packages.mapbox
- python38Packages.moto
- python38Packages.mypy-boto3-builder
- python38Packages.mypy-boto3-s3
- python38Packages.parsel
- python38Packages.pathy
- python38Packages.pycognito
- python38Packages.pynamodb
- python38Packages.rasterio
- python38Packages.s3fs
- python38Packages.s3transfer
- python38Packages.sagemaker
- python38Packages.sapi-python-client
- python38Packages.serverlessrepo
- python38Packages.slack-sdk
- python38Packages.slicedimage
- python38Packages.smart-open
- python38Packages.snowflake-connector-python
- python38Packages.snowflake-sqlalchemy
- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.tensorboardx
- python38Packages.textacy
- python38Packages.warrant
- python39Packages.aiobotocore
- python39Packages.aws-adfs
- python39Packages.aws-sam-translator
- python39Packages.aws-xray-sdk
- python39Packages.boto3
- python39Packages.botocore
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.cartopy
- python39Packages.celery
- python39Packages.certbot-dns-route53
- python39Packages.cfn-lint
- python39Packages.chalice
- python39Packages.credstash
- python39Packages.dependency-injector
- python39Packages.django-anymail
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.ec2instanceconnectcli
- python39Packages.fiona
- python39Packages.flowlogs_reader
- python39Packages.fs-s3fs
- python39Packages.gradient
- python39Packages.hass-nabucasa
- python39Packages.itemloaders
- python39Packages.kombu
- python39Packages.mapbox
- python39Packages.moto
- python39Packages.mypy-boto3-builder
- python39Packages.mypy-boto3-s3
- python39Packages.parsel
- python39Packages.pycognito
- python39Packages.pynamodb
- python39Packages.rasterio
- python39Packages.s3fs
- python39Packages.s3transfer
- python39Packages.sagemaker
- python39Packages.sapi-python-client
- python39Packages.serverlessrepo
- python39Packages.slack-sdk
- python39Packages.slicedimage
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.tensorboardx
- python39Packages.warrant
- s3bro
- s4cmd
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
- ssm-session-manager-plugin
- streamlit
- tts
