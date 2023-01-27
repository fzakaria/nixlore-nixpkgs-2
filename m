From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.fastapi: 0.88.0 -> 0.92.0
Date: Fri, 27 Jan 2023 23:23:57 +0000
Message-ID: <213025.c1407186729@nixpkgs.nixlore.dev>
In-Reply-To: <213025@nixpkgs.nixlore.dev>
References: <213025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213025#issuecomment-1407186729
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 213025` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pytest-ansible
- python311Packages.pytest-ansible

  24 packages failed to build:

- dyndnsc
- python310Packages.json-logging
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-later
- python311Packages.ansible-lint
- python311Packages.ansible-runner
- python311Packages.aria2p
- python311Packages.dependency-injector
- python311Packages.etebase-server
- python311Packages.fastapi
- python311Packages.fastapi-mail
- python311Packages.geoip2
- python311Packages.json-logging
- python311Packages.mocket
- python311Packages.ormar
- python311Packages.parsedmarc
- python311Packages.slowapi
- python311Packages.sopel
- python311Packages.strawberry-graphql
- python311Packages.ttp
- spotdl

  25 packages built:

- ansible (ansible_2_14 ,python310Packages.ansible-core)
- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_12
- ansible_2_13
- etebase-server (python310Packages.etebase-server)
- kargo
- parsedmarc (python310Packages.parsedmarc)
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python310Packages.aria2p
- python310Packages.dependency-injector
- python310Packages.fastapi
- python310Packages.fastapi-mail
- python310Packages.geoip2
- python310Packages.mocket
- python310Packages.ormar
- python310Packages.slowapi
- python310Packages.sopel
- python310Packages.strawberry-graphql
- ttp (python310Packages.ttp)
- soco-cli
- theharvester

- python310Packages.json-logging was flaky.
