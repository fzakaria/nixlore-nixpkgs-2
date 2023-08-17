From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.httptools: 0.5.0 -> 0.6.0
Date: Thu, 17 Aug 2023 06:42:24 +0000
Message-ID: <249638.c1681712411@nixpkgs.nixlore.dev>
In-Reply-To: <249638@nixpkgs.nixlore.dev>
References: <249638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249638#issuecomment-1681712411
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 249638` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- netbox_3_3

  9 packages failed to build:

- netbox
- python310Packages.ansible-kernel
- python310Packages.ansible-kernel.dist
- python310Packages.ansible-runner
- python310Packages.ansible-runner.dist
- python311Packages.django-admin-sortable2
- python311Packages.django-admin-sortable2.dist
- python311Packages.django_4
- python311Packages.django_4.dist

  124 packages built:

- ansible (ansible_2_15 ,python310Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible.dist (ansible_2_15.dist ,python310Packages.ansible-core.dist)
- ansible_2_13
- ansible_2_13.dist
- ansible_2_14
- ansible_2_14.dist
- baserow
- baserow.dist
- dmarc-metrics-exporter
- dmarc-metrics-exporter.dist
- dyndnsc
- dyndnsc.dist
- healthchecks
- irrd
- irrd.dist
- kargo
- kargo.dist
- paperless-ngx
- parsedmarc (python310Packages.parsedmarc)
- parsedmarc.dist (python310Packages.parsedmarc.dist)
- peering-manager
- picosnitch
- picosnitch.dist
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-compat.dist
- python310Packages.ansible-vault-rw
- python310Packages.ansible-vault-rw.dist
- python310Packages.ansible.dist
- python310Packages.django-admin-sortable2
- python310Packages.django-admin-sortable2.dist
- python310Packages.django_4
- python310Packages.django_4.dist
- python310Packages.elastic-apm
- python310Packages.elastic-apm.dist
- python310Packages.entrance
- python310Packages.entrance-with-router-features
- python310Packages.entrance-with-router-features.dist
- python310Packages.entrance.dist
- python310Packages.geoip2
- python310Packages.geoip2.dist
- python310Packages.httptools
- python310Packages.httptools.dist
- python310Packages.json-logging
- python310Packages.json-logging.dist
- python310Packages.mocket
- python310Packages.mocket.dist
- python310Packages.pytest-ansible
- python310Packages.pytest-ansible.dist
- python310Packages.pytest-testinfra
- python310Packages.pytest-testinfra.dist
- python310Packages.sanic
- python310Packages.sanic-auth
- python310Packages.sanic-auth.dist
- python310Packages.sanic-testing
- python310Packages.sanic-testing.dist
- python310Packages.sanic-testing.testsout
- python310Packages.sanic.dist
- python310Packages.slack-bolt
- python310Packages.slack-bolt.dist
- python310Packages.sopel
- python310Packages.sopel.dist
- python310Packages.strawberry-graphql
- python310Packages.strawberry-graphql.dist
- ttp (python310Packages.ttp)
- ttp.dist (python310Packages.ttp.dist)
- python310Packages.unstructured-api-tools
- python310Packages.unstructured-api-tools.dist
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-compat.dist
- python311Packages.ansible-core
- python311Packages.ansible-core.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.ansible-vault-rw
- python311Packages.ansible-vault-rw.dist
- python311Packages.ansible.dist
- python311Packages.elastic-apm
- python311Packages.elastic-apm.dist
- python311Packages.entrance
- python311Packages.entrance-with-router-features
- python311Packages.entrance-with-router-features.dist
- python311Packages.entrance.dist
- python311Packages.geoip2
- python311Packages.geoip2.dist
- python311Packages.httptools
- python311Packages.httptools.dist
- python311Packages.json-logging
- python311Packages.json-logging.dist
- python311Packages.mocket
- python311Packages.mocket.dist
- python311Packages.parsedmarc
- python311Packages.parsedmarc.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.pytest-testinfra
- python311Packages.pytest-testinfra.dist
- python311Packages.sanic
- python311Packages.sanic-auth
- python311Packages.sanic-auth.dist
- python311Packages.sanic-testing
- python311Packages.sanic-testing.dist
- python311Packages.sanic-testing.testsout
- python311Packages.sanic.dist
- python311Packages.slack-bolt
- python311Packages.slack-bolt.dist
- python311Packages.sopel
- python311Packages.sopel.dist
- python311Packages.strawberry-graphql
- python311Packages.strawberry-graphql.dist
- python311Packages.ttp
- python311Packages.ttp.dist
- python311Packages.unstructured-api-tools
- python311Packages.unstructured-api-tools.dist
- strictdoc
- strictdoc.dist
- tandoor-recipes
