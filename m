From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python310Packages.mocket: 3.10.9 -> 3.11.0
Date: Mon, 20 Feb 2023 10:18:17 +0000
Message-ID: <217295.c1436693040@nixpkgs.nixlore.dev>
In-Reply-To: <217295@nixpkgs.nixlore.dev>
References: <217295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217295#issuecomment-1436693040
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 217295` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pytest-ansible
- python311Packages.pytest-ansible

  25 packages failed to build:

- ansible (python310Packages.ansible-core)
- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_12
- ansible_2_13
- kargo
- parsedmarc (python310Packages.parsedmarc)
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python310Packages.geoip2
- python310Packages.sopel
- ttp (python310Packages.ttp)
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-later
- python311Packages.ansible-lint
- python311Packages.ansible-runner
- python311Packages.geoip2
- python311Packages.parsedmarc
- python311Packages.sopel
- python311Packages.ttp

  2 packages built:

- python310Packages.mocket
- python311Packages.mocket
