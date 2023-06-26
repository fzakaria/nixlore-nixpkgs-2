From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ttp: 0.9.4 -> 0.9.5
Date: Mon, 26 Jun 2023 17:45:18 +0000
Message-ID: <239957.c1607943693@nixpkgs.nixlore.dev>
In-Reply-To: <239957@nixpkgs.nixlore.dev>
References: <239957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239957#issuecomment-1607943693
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 239957` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python311Packages.pytest-testinfra
- python311Packages.pytest-testinfra.dist

  40 packages built:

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
- kargo
- kargo.dist
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-compat.dist
- python310Packages.ansible-kernel
- python310Packages.ansible-kernel.dist
- python310Packages.ansible-runner
- python310Packages.ansible-runner.dist
- python310Packages.ansible.dist
- python310Packages.pytest-ansible
- python310Packages.pytest-ansible.dist
- python310Packages.pytest-testinfra
- python310Packages.pytest-testinfra.dist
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
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist
- python311Packages.ttp
- python311Packages.ttp.dist
