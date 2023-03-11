From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.sqlalchemy_1: bring back 1.x for .databases
Date: Sat, 11 Mar 2023 16:20:06 +0000
Message-ID: <220680.c1464945552@nixpkgs.nixlore.dev>
In-Reply-To: <220680@nixpkgs.nixlore.dev>
References: <220680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220680#issuecomment-1464945552
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 220680` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pytest-ansible
- python311Packages.pytest-ansible

  11 packages failed to build:

- ntfy
- parsedmarc (python310Packages.parsedmarc)
- python310Packages.ormar
- python310Packages.slack-sdk
- python310Packages.slowapi
- python311Packages.ormar
- python311Packages.parsedmarc
- python311Packages.slack-sdk
- python311Packages.slowapi
- python311Packages.sopel
- theharvester

  43 packages built:

- ansible (python310Packages.ansible-core)
- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_12
- ansible_2_13
- etebase-server (python310Packages.etebase-server)
- kargo
- khoj
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python310Packages.aria2p
- python310Packages.databases
- python310Packages.dependency-injector
- python310Packages.fastapi
- python310Packages.fastapi-mail
- python310Packages.geoip2
- python310Packages.mocket
- python310Packages.orm
- python310Packages.sopel
- python310Packages.sqlalchemy_1
- ttp (python310Packages.ttp)
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-later
- python311Packages.ansible-lint
- python311Packages.ansible-runner
- python311Packages.aria2p
- python311Packages.databases
- python311Packages.dependency-injector
- python311Packages.etebase-server
- python311Packages.fastapi
- python311Packages.fastapi-mail
- python311Packages.geoip2
- python311Packages.mocket
- python311Packages.orm
- python311Packages.sqlalchemy_1
- python311Packages.ttp
- soco-cli
- spotdl
