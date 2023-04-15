From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.deepdiff: 6.2.3 -> 6.3.0
Date: Sat, 15 Apr 2023 18:48:55 +0000
Message-ID: <226320.c1509925995@nixpkgs.nixlore.dev>
In-Reply-To: <226320@nixpkgs.nixlore.dev>
References: <226320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226320#issuecomment-1509925995
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 226320` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- python310Packages.pytest-ansible
- python310Packages.pytest-ansible.dist
- python310Packages.runway-python
- python310Packages.runway-python.dist
- python311Packages.atsim_potentials
- python311Packages.atsim_potentials.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.runway-python
- python311Packages.runway-python.dist

  64 packages built:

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
- appdaemon
- appdaemon.dist
- deepdiff (python310Packages.deepdiff)
- deepdiff.dist (python310Packages.deepdiff.dist)
- home-assistant-component-tests.apple_tv
- home-assistant-component-tests.litterrobot
- kargo
- kargo.dist
- poetry
- poetry.dist
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-audit-plugin.dist
- poetryPlugins.poetry-plugin-up
- poetryPlugins.poetry-plugin-up.dist
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-compat.dist
- python310Packages.ansible-kernel
- python310Packages.ansible-kernel.dist
- python310Packages.ansible-runner
- python310Packages.ansible-runner.dist
- python310Packages.ansible.dist
- python310Packages.atsim_potentials
- python310Packages.atsim_potentials.dist
- python310Packages.pyatv
- python310Packages.pyatv.dist
- python310Packages.pylitterbot
- python310Packages.pylitterbot.dist
- ttp (python310Packages.ttp)
- ttp.dist (python310Packages.ttp.dist)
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
- python311Packages.deepdiff
- python311Packages.deepdiff.dist
- python311Packages.pyatv
- python311Packages.pyatv.dist
- python311Packages.pylitterbot
- python311Packages.pylitterbot.dist
- python311Packages.ttp
- python311Packages.ttp.dist
- sublime-music
- sublime-music.dist
