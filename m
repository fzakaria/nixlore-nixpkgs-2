From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.s3transfer: enable tests
Date: Mon, 10 Jan 2022 20:26:15 +0000
Message-ID: <154280.c1009313364@nixpkgs.nixlore.dev>
In-Reply-To: <154280@nixpkgs.nixlore.dev>
References: <154280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154280#issuecomment-1009313364
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 154280` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- mlflow-server

  51 packages failed to build:

- aws-sam-cli
- awslimitchecker
- home-assistant
- lexicon
- mapproxy
- python310Packages.buildbot
- python310Packages.buildbot-full
- python310Packages.buildbot-ui
- python310Packages.cartopy
- python310Packages.celery
- python310Packages.certbot-dns-route53
- python310Packages.cloudsplaining
- python310Packages.dependency-injector
- python310Packages.django-raster
- python310Packages.django-rq
- python310Packages.djmail
- python310Packages.fiona
- python310Packages.flower
- python310Packages.flowlogs_reader
- python310Packages.gensim
- python310Packages.geopandas
- python310Packages.gradient
- python310Packages.hass-nabucasa
- python310Packages.mapbox
- python310Packages.moto
- python310Packages.osmnx
- python310Packages.parsedmarc
- python310Packages.pathy
- python310Packages.pyhiveapi
- python310Packages.sentry-sdk
- python310Packages.serverlessrepo
- python310Packages.slack-sdk
- python310Packages.slicedimage
- python310Packages.smart-open
- python310Packages.snowflake-connector-python
- python310Packages.snowflake-sqlalchemy
- python310Packages.spacy
- python310Packages.spacy-transformers
- python310Packages.tensorboardx
- python310Packages.textacy
- python39Packages.cartopy
- python39Packages.geopandas
- python39Packages.osmnx
- python39Packages.serverlessrepo
- python39Packages.snowflake-connector-python
- python39Packages.snowflake-sqlalchemy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy
- sourcehut.metasrht
- tts

  102 packages built:

- alerta-server
- aws-google-auth
- aws-mfa
- awscli
- awscli2
- awslogs
- barman
- bash-my-aws
- buildbot (python39Packages.buildbot)
- buildbot-full (python39Packages.buildbot-full)
- buildbot-ui (python39Packages.buildbot-ui)
- certbot-full
- checkov
- cloud-custodian
- credstash (python39Packages.credstash)
- cura
- deja-dup
- duplicity
- duply
- dvc-with-remotes
- elasticsearch-curator
- git-remote-codecommit
- gns3-gui
- gns3-server
- iceshelf
- luigi
- moodle-dl
- moz-phab
- nimbo
- ntfy
- octoprint
- parquet-tools
- python310Packages.aws-sam-translator
- python310Packages.boto3
- python310Packages.cfn-lint
- python310Packages.credstash
- python310Packages.django-anymail
- python310Packages.ec2instanceconnectcli
- python310Packages.fs-s3fs
- python310Packages.mypy-boto3-builder
- python310Packages.mypy-boto3-s3
- python310Packages.pyathena
- python310Packages.pycognito
- python310Packages.rasterio
- python310Packages.s3transfer
- python310Packages.sagemaker
- python310Packages.sapi-python-client
- python310Packages.warrant
- python39Packages.aws-sam-translator
- python39Packages.boto3
- python39Packages.celery
- python39Packages.certbot-dns-route53
- python39Packages.cfn-lint
- python39Packages.cloudsplaining
- python39Packages.dependency-injector
- python39Packages.django-anymail
- python39Packages.django-raster
- python39Packages.django-rq
- python39Packages.djmail
- python39Packages.ec2instanceconnectcli
- python39Packages.fiona
- python39Packages.flower
- python39Packages.flowlogs_reader
- python39Packages.fs-s3fs
- python39Packages.gensim
- python39Packages.gradient
- python39Packages.hass-nabucasa
- python39Packages.mapbox
- python39Packages.moto
- python39Packages.mypy-boto3-builder
- python39Packages.mypy-boto3-s3
- python39Packages.parsedmarc
- python39Packages.pathy
- python39Packages.pyathena
- python39Packages.pycognito
- python39Packages.pyhiveapi
- python39Packages.rasterio
- python39Packages.s3transfer
- python39Packages.sagemaker
- python39Packages.sapi-python-client
- python39Packages.sentry-sdk
- python39Packages.slack-sdk
- python39Packages.slicedimage
- python39Packages.smart-open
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
- sourcehut.pastesrht
- sourcehut.todosrht
- ssm-session-manager-plugin
- streamlit
- tribler
