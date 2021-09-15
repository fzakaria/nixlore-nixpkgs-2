From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Wed, 15 Sep 2021 13:51:30 +0000
Message-ID: <137838.c920037876@nixpkgs.nixlore.dev>
In-Reply-To: <137838@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#issuecomment-920037876
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 137838` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- python38Packages.tempest: log was empty
- python39Packages.tempest: log was empty

16 packages built:

- openstackclient (python39Packages.python-openstackclient)
- python38Packages.openstacksdk
- python38Packages.osc-lib
- python38Packages.python-glanceclient
- python38Packages.python-heatclient
- python38Packages.python-ironicclient
- python38Packages.python-manilaclient
- python38Packages.python-openstackclient
- python38Packages.python-swiftclient
- python39Packages.openstacksdk
- python39Packages.osc-lib
- python39Packages.python-glanceclient
- python39Packages.python-heatclient
- python39Packages.python-ironicclient
- python39Packages.python-manilaclient
- swiftclient (python39Packages.python-swiftclient)
