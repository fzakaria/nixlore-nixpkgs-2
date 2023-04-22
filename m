From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.peewee: 3.15.4 -> 3.16.2
Date: Sat, 22 Apr 2023 15:59:09 +0000
Message-ID: <227631.c1518692209@nixpkgs.nixlore.dev>
In-Reply-To: <227631@nixpkgs.nixlore.dev>
References: <227631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227631#issuecomment-1518692209
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 227631` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  21 packages failed to build:

- chatgpt-retrieval-plugin
- chatgpt-retrieval-plugin.dist
- etesync-dav
- etesync-dav.dist
- netbox
- paperless-ngx
- peering-manager
- python310Packages.ormar
- python310Packages.ormar.dist
- python310Packages.pytest-ansible
- python310Packages.pytest-ansible.dist
- python311Packages.django-admin-sortable2
- python311Packages.django-admin-sortable2.dist
- python311Packages.django_4
- python311Packages.django_4.dist
- python311Packages.ormar
- python311Packages.ormar.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.sopel
- python311Packages.sopel.dist

  143 packages built:

- ansible (python310Packages.ansible-core)
- ansible-later (python310Packages.ansible-later)
- ansible-later.dist (python310Packages.ansible-later.dist)
- ansible-lint (python310Packages.ansible-lint)
- ansible-lint.dist (python310Packages.ansible-lint.dist)
- ansible.dist (python310Packages.ansible-core.dist)
- ansible_2_12
- ansible_2_12.dist
- ansible_2_13
- ansible_2_13.dist
- cozy
- etebase-server (python310Packages.etebase-server)
- gkraken
- gwe
- healthchecks
- kargo
- kargo.dist
- khoj
- khoj.dist
- matrix-commander
- matrix-commander.dist
- mirage-im
- opsdroid
- opsdroid.dist
- pantalaimon
- pantalaimon-headless
- pantalaimon-headless.dist
- pantalaimon.dist
- parsedmarc (python310Packages.parsedmarc)
- parsedmarc.dist (python310Packages.parsedmarc.dist)
- pgadmin4
- pgadmin4-desktopmode
- pgadmin4-desktopmode.dist
- pgadmin4.dist
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-compat.dist
- python310Packages.ansible-kernel
- python310Packages.ansible-kernel.dist
- python310Packages.ansible-runner
- python310Packages.ansible-runner.dist
- python310Packages.ansible.dist
- python310Packages.aria2p
- python310Packages.aria2p.dist
- python310Packages.dependency-injector
- python310Packages.dependency-injector.dist
- python310Packages.django-admin-sortable2
- python310Packages.django-admin-sortable2.dist
- python310Packages.django_4
- python310Packages.django_4.dist
- python310Packages.etesync
- python310Packages.etesync.dist
- python310Packages.fastapi
- python310Packages.fastapi-mail
- python310Packages.fastapi-mail.dist
- python310Packages.fastapi.dist
- python310Packages.flask-admin
- python310Packages.flask-admin.dist
- python310Packages.flask-security-too
- python310Packages.flask-security-too.dist
- python310Packages.geoip2
- python310Packages.geoip2.dist
- python310Packages.matrix-nio
- python310Packages.matrix-nio.dist
- python310Packages.mocket
- python310Packages.mocket.dist
- python310Packages.nplusone
- python310Packages.nplusone.dist
- python310Packages.peewee
- python310Packages.peewee-migrate
- python310Packages.peewee-migrate.dist
- python310Packages.peewee.dist
- python310Packages.slowapi
- python310Packages.slowapi.dist
- python310Packages.sopel
- python310Packages.sopel.dist
- ttp (python310Packages.ttp)
- ttp.dist (python310Packages.ttp.dist)
- python310Packages.wtf-peewee
- python310Packages.wtf-peewee.dist
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-compat.dist
- python311Packages.ansible-core
- python311Packages.ansible-core.dist
- python311Packages.ansible-kernel
- python311Packages.ansible-kernel.dist
- python311Packages.ansible-later
- python311Packages.ansible-later.dist
- python311Packages.ansible-lint
- python311Packages.ansible-lint.dist
- python311Packages.ansible-runner
- python311Packages.ansible-runner.dist
- python311Packages.ansible.dist
- python311Packages.aria2p
- python311Packages.aria2p.dist
- python311Packages.dependency-injector
- python311Packages.dependency-injector.dist
- python311Packages.etebase-server
- python311Packages.etesync
- python311Packages.etesync.dist
- python311Packages.fastapi
- python311Packages.fastapi-mail
- python311Packages.fastapi-mail.dist
- python311Packages.fastapi.dist
- python311Packages.flask-admin
- python311Packages.flask-admin.dist
- python311Packages.geoip2
- python311Packages.geoip2.dist
- python311Packages.matrix-nio
- python311Packages.matrix-nio.dist
- python311Packages.mocket
- python311Packages.mocket.dist
- python311Packages.nplusone
- python311Packages.nplusone.dist
- python311Packages.parsedmarc
- python311Packages.parsedmarc.dist
- python311Packages.peewee
- python311Packages.peewee-migrate
- python311Packages.peewee-migrate.dist
- python311Packages.peewee.dist
- python311Packages.slowapi
- python311Packages.slowapi.dist
- python311Packages.ttp
- python311Packages.ttp.dist
- python311Packages.wtf-peewee
- python311Packages.wtf-peewee.dist
- semgrep
- semgrep.dist
- soco-cli
- soco-cli.dist
- spotdl
- spotdl.dist
- sqlite-web
- sqlite-web.dist
- sublime-music
- sublime-music.dist
- tandoor-recipes
- theharvester
- theharvester.dist
- vorta
- vorta.dist
- weechatScripts.weechat-matrix
