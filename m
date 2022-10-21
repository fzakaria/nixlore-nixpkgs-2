From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mocket: disable test_gethostbyname
Date: Fri, 21 Oct 2022 19:28:19 +0000
Message-ID: <197078.c1287356687@nixpkgs.nixlore.dev>
In-Reply-To: <197078@nixpkgs.nixlore.dev>
References: <197078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197078#issuecomment-1287356687
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 197078` run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python310Packages.pytest-ansible
- python39Packages.pytest-ansible

  25 packages built:

- ansible (ansible_2_12)
- ansible-later (python310Packages.ansible-later)
- ansible-lint (python310Packages.ansible-lint)
- ansible_2_13 (python310Packages.ansible-core)
- parsedmarc (python310Packages.parsedmarc)
- python310Packages.ansible
- python310Packages.ansible-compat
- python310Packages.ansible-kernel
- python310Packages.ansible-runner
- python310Packages.geoip2
- python310Packages.mocket
- python310Packages.sopel
- ttp (python310Packages.ttp)
- python39Packages.ansible
- python39Packages.ansible-compat
- python39Packages.ansible-core
- python39Packages.ansible-kernel
- python39Packages.ansible-later
- python39Packages.ansible-lint
- python39Packages.ansible-runner
- python39Packages.geoip2
- python39Packages.mocket
- python39Packages.parsedmarc
- python39Packages.sopel
- python39Packages.ttp
