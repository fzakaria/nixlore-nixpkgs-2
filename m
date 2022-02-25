From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.scp: 0.14.3 -> 0.14.4
Date: Fri, 25 Feb 2022 18:13:20 +0000
Message-ID: <161704.r894011062@nixpkgs.nixlore.dev>
In-Reply-To: <161704@nixpkgs.nixlore.dev>
References: <161704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161704#pullrequestreview-894011062
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

Result of nixpkgs-review pr 161704 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)  5 packages failed to build:

- napalm
- python310Packages.napalm
- python310Packages.napalm-hp-procurve
- python39Packages.napalm
- python39Packages.napalm-hp-procurve    16 packages built:

- ansible (python39Packages.ansible-core)
- ansible-lint (python39Packages.ansible-lint)
- ansible_2_10 (python39Packages.ansible-base)
- ansible_2_11
- azure-cli
- python310Packages.ansible-base
- python310Packages.ansible-core
- python310Packages.ansible-lint
- python310Packages.junos-eznc
- python310Packages.netmiko
- python310Packages.robotframework-sshlibrary
- python310Packages.scp
- python39Packages.junos-eznc
- python39Packages.netmiko
- python39Packages.robotframework-sshlibrary
- python39Packages.scp

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
