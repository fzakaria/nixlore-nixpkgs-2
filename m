From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python3Packages.autobahn: 20.12.3 -> 21.3.1
Date: Wed, 05 May 2021 05:53:48 +0000
Message-ID: <112318.c832430902@nixpkgs.nixlore.dev>
In-Reply-To: <112318@nixpkgs.nixlore.dev>
References: <112318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112318#issuecomment-832430902
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112318` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)

  25 packages built:

- gnome-keysign
- grab-site
- magic-wormhole (python38Packages.magic-wormhole)
- python38Packages.autobahn
- python38Packages.channels
- python38Packages.channels-redis
- python38Packages.daphne
- python38Packages.labgrid
- python38Packages.magic-wormhole-mailbox-server
- python38Packages.py-ubjson
- python38Packages.python-binance
- python38Packages.txaio
- python39Packages.autobahn
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.channels
- python39Packages.channels-redis
- python39Packages.daphne
- python39Packages.labgrid
- python39Packages.magic-wormhole
- python39Packages.magic-wormhole-mailbox-server
- python39Packages.py-ubjson
- python39Packages.python-binance
- python39Packages.txaio

Tests are not rock-solid...
