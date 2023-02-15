From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.ncclient: add missing input
Date: Wed, 15 Feb 2023 23:29:04 +0000
Message-ID: <216549.c1432222791@nixpkgs.nixlore.dev>
In-Reply-To: <216549@nixpkgs.nixlore.dev>
References: <216549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216549#issuecomment-1432222791
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 216549` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pytest-ansible
- python311Packages.pytest-ansible

  10 packages failed to build:

- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-later
- python311Packages.ansible-lint
- python311Packages.ansible-runner
- python311Packages.junos-eznc
- python311Packages.napalm
- python311Packages.napalm-hp-procurve

  19 packages built:

- ansible (python310Packages.ansible-core)
- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_12
- ansible_2_13
- kargo
- napalm
- peering-manager
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python310Packages.entrance-with-router-features
- python310Packages.junos-eznc
- python310Packages.napalm
- python310Packages.napalm-hp-procurve
- python310Packages.ncclient
- python311Packages.entrance-with-router-features
- python311Packages.ncclient
