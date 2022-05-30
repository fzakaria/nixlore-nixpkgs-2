From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.maxminddb: remove ipaddress usage, update homepage
Date: Mon, 30 May 2022 03:19:05 +0000
Message-ID: <175385.r988741412@nixpkgs.nixlore.dev>
In-Reply-To: <175385@nixpkgs.nixlore.dev>
References: <175385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175385#pullrequestreview-988741412
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 175385 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  3 packages marked as broken and skipped:

- python310Packages.pytest-ansible
- python39Packages.pytest-ansible
- zeronet    25 packages built:

- ansible (ansible_2_12)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_13 (python39Packages.ansible-core)
- kargo
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-core
- python310Packages.ansible-kernel
- python310Packages.ansible-lint
- python310Packages.ansible-runner
- python310Packages.geoip2
- python310Packages.maxminddb
- python310Packages.parsedmarc
- python310Packages.sopel
- python310Packages.ttp
- python39Packages.ansible
- python39Packages.ansible-compat
- python39Packages.ansible-kernel
- python39Packages.ansible-runner
- python39Packages.geoip2
- python39Packages.maxminddb
- python39Packages.parsedmarc
- python39Packages.sopel
- ttp (python39Packages.ttp)
- zeronet-conservancy

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
