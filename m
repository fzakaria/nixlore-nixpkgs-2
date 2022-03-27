From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.keystoneauth1: 4.4.0 -> 4.5.0
Date: Sun, 27 Mar 2022 22:47:41 +0000
Message-ID: <165988.c1080035454@nixpkgs.nixlore.dev>
In-Reply-To: <165988@nixpkgs.nixlore.dev>
References: <165988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165988#issuecomment-1080035454
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 165988` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages failed to build and already failed to build on hydra master:

- python310Packages.osc-lib: plain log <https://termbin.com/nsvx>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/3925772e282e314c88aaeab71f81a8db/raw/index.html>
- python310Packages.python-heatclient: log was empty
- python310Packages.python-ironicclient: log was empty
- python310Packages.python-manilaclient: log was empty
- python310Packages.python-openstackclient: log was empty

19 packages built:

- openstackclient (python39Packages.python-openstackclient)
- python310Packages.keystoneauth1
- python310Packages.openstacksdk
- python310Packages.python-cinderclient
- python310Packages.python-glanceclient
- python310Packages.python-keystoneclient
- python310Packages.python-novaclient
- python310Packages.python-swiftclient
- python39Packages.keystoneauth1
- python39Packages.openstacksdk
- python39Packages.osc-lib
- python39Packages.python-cinderclient
- python39Packages.python-glanceclient
- python39Packages.python-heatclient
- python39Packages.python-ironicclient
- python39Packages.python-keystoneclient
- python39Packages.python-manilaclient
- python39Packages.python-novaclient
- swiftclient (python39Packages.python-swiftclient)
