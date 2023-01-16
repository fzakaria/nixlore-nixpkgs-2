From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pook: 1.1.0 -> 1.1.1
Date: Mon, 16 Jan 2023 00:15:27 +0000
Message-ID: <210931.c1383296479@nixpkgs.nixlore.dev>
In-Reply-To: <210931@nixpkgs.nixlore.dev>
References: <210931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210931#issuecomment-1383296479
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 210931` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pytest-ansible
- python311Packages.pytest-ansible

  24 packages failed to build:

- ansible (ansible_2_14 ,python310Packages.ansible-core)
- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_12
- ansible_2_13
- kargo
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- ttp (python310Packages.ttp)
- python311Packages.ansible
- python311Packages.ansible-compat
- python311Packages.ansible-core
- python311Packages.ansible-kernel
- python311Packages.ansible-later
- python311Packages.ansible-lint
- python311Packages.ansible-runner
- python311Packages.geoip2
- python311Packages.mocket
- python311Packages.parsedmarc
- python311Packages.pook
- python311Packages.sopel
- python311Packages.ttp

  5 packages built:

- parsedmarc (python310Packages.parsedmarc)
- python310Packages.geoip2
- python310Packages.mocket
- python310Packages.pook
- python310Packages.sopel
