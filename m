From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.osc-lib: 2.4.2 -> 2.5.0
Date: Sat, 19 Feb 2022 02:50:35 +0000
Message-ID: <160811.c1045611582@nixpkgs.nixlore.dev>
In-Reply-To: <160811@nixpkgs.nixlore.dev>
References: <160811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160811#issuecomment-1045611582
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 160811` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and already failed to build on hydra master:

- python310Packages.osc-lib: log was empty
- python310Packages.python-heatclient: log was empty
- python310Packages.python-ironicclient: log was empty
- python310Packages.python-manilaclient: log was empty
- python310Packages.python-openstackclient: log was empty

5 packages built:

- openstackclient (python39Packages.python-openstackclient)
- python39Packages.osc-lib
- python39Packages.python-heatclient
- python39Packages.python-ironicclient
- python39Packages.python-manilaclient
