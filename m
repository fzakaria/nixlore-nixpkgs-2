From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.deepdiff: 6.2.1 -> 6.2.3
Date: Tue, 07 Feb 2023 02:00:39 +0000
Message-ID: <214681.c1420058708@nixpkgs.nixlore.dev>
In-Reply-To: <214681@nixpkgs.nixlore.dev>
References: <214681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214681#issuecomment-1420058708
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 214681` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pytest-ansible
- python311Packages.pytest-ansible

  9 packages failed to build:

- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-later
- python311Packages.ansible-lint
- python311Packages.ansible-runner
- python311Packages.atsim_potentials
- python311Packages.ttp

  26 packages built:

- ansible (ansible_2_14 ,python310Packages.ansible-core)
- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_12
- ansible_2_13
- appdaemon
- deepdiff (python310Packages.deepdiff)
- home-assistant-component-tests.apple_tv
- home-assistant-component-tests.litterrobot
- kargo
- poetry
- poetryPlugins.poetry-audit-plugin
- poetryPlugins.poetry-plugin-up
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python310Packages.atsim_potentials
- python310Packages.pyatv
- python310Packages.pylitterbot
- python310Packages.runway-python
- ttp (python310Packages.ttp)
- python311Packages.deepdiff
- python311Packages.pyatv
- python311Packages.pylitterbot
- sublime-music
