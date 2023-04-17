From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.ttp-templates: 0.3.2 -> 0.3.4
Date: Mon, 17 Apr 2023 19:37:28 +0000
Message-ID: <223509.c1511974398@nixpkgs.nixlore.dev>
In-Reply-To: <223509@nixpkgs.nixlore.dev>
References: <223509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223509#issuecomment-1511974398
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 223509` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python310Packages.pytest-ansible
- python310Packages.pytest-ansible.dist
- python311Packages.pytest-ansible
- python311Packages.pytest-ansible.dist

  42 packages built:

- ansible (ansible_2_14 ,python310Packages.ansible-core)
- ansible-later (python310Packages.ansible-later)
- ansible-later.dist (python310Packages.ansible-later.dist)
- ansible-lint (python310Packages.ansible-lint)
- ansible-lint.dist (python310Packages.ansible-lint.dist)
- ansible.dist (ansible_2_14.dist ,python310Packages.ansible-core.dist)
- ansible_2_12
- ansible_2_12.dist
- ansible_2_13
- ansible_2_13.dist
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
- ttp (python310Packages.ttp)
- python310Packages.ttp-templates
- python310Packages.ttp-templates.dist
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
- python311Packages.ttp
- python311Packages.ttp-templates
- python311Packages.ttp-templates.dist
- python311Packages.ttp.dist
