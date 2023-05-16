From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.geoip2: 4.6.0 -> 4.7.0
Date: Tue, 16 May 2023 21:34:03 +0000
Message-ID: <232300.c1550382989@nixpkgs.nixlore.dev>
In-Reply-To: <232300@nixpkgs.nixlore.dev>
References: <232300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232300#issuecomment-1550382989
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 232300` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.sopel
- python311Packages.sopel.dist

  66 packages built:

- ansible (python310Packages.ansible-core)
- ansible-later
- ansible-later.dist
- ansible-lint
- ansible-lint.dist
- ansible.dist (python310Packages.ansible-core.dist)
- ansible_2_13
- ansible_2_13.dist
- ansible_2_14
- ansible_2_14.dist
- healthchecks
- kargo
- kargo.dist
- netbox
- paperless-ngx
- parsedmarc (python310Packages.parsedmarc)
- parsedmarc.dist (python310Packages.parsedmarc.dist)
- peering-manager
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-compat.dist
- python310Packages.ansible-kernel
- python310Packages.ansible-kernel.dist
- python310Packages.ansible-runner
- python310Packages.ansible-runner.dist
- python310Packages.ansible.dist
- python310Packages.django-admin-sortable2
- python310Packages.django-admin-sortable2.dist
- python310Packages.django_4
- python310Packages.django_4.dist
- python310Packages.geoip2
- python310Packages.geoip2.dist
- python310Packages.maxminddb
- python310Packages.maxminddb.dist
- python310Packages.pytest-ansible
- python310Packages.pytest-ansible.dist
- python310Packages.sopel
- python310Packages.sopel.dist
- ttp (python310Packages.ttp)
- ttp.dist (python310Packages.ttp.dist)
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-compat.dist
- python311Packages.ansible-core
- python311Packages.ansible-core.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.ansible.dist
- python311Packages.django-admin-sortable2
- python311Packages.django-admin-sortable2.dist
- python311Packages.django_4
- python311Packages.django_4.dist
- python311Packages.geoip2
- python311Packages.geoip2.dist
- python311Packages.maxminddb
- python311Packages.maxminddb.dist
- python311Packages.parsedmarc
- python311Packages.parsedmarc.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.ttp
- python311Packages.ttp.dist
- tandoor-recipes
- zeronet-conservancy

sopel fails on master as well
