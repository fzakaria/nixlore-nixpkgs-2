From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python310Packages.txaio: 22.2.1 -> 23.1.1
Date: Tue, 17 Jan 2023 08:26:46 +0000
Message-ID: <211198.c1385014256@nixpkgs.nixlore.dev>
In-Reply-To: <211198@nixpkgs.nixlore.dev>
References: <211198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211198#issuecomment-1385014256
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 211198` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages failed to build:

- buildbot (python310Packages.buildbot)
- buildbot-full (python310Packages.buildbot-full)
- buildbot-ui (python310Packages.buildbot-ui)
- python311Packages.autobahn
- python311Packages.buildbot
- python311Packages.buildbot-full
- python311Packages.buildbot-ui
- python311Packages.buildbot-worker
- python311Packages.channels
- python311Packages.channels-redis
- python311Packages.daphne
- python311Packages.labgrid
- python311Packages.magic-wormhole
- python311Packages.magic-wormhole-mailbox-server
- python311Packages.magic-wormhole-transit-relay

  16 packages built:

- baserow
- buildbot-worker (python310Packages.buildbot-worker)
- gnome-keysign
- grab-site
- magic-wormhole (python310Packages.magic-wormhole)
- paperless-ngx
- python310Packages.autobahn
- python310Packages.channels
- python310Packages.channels-redis
- python310Packages.daphne
- python310Packages.labgrid
- python310Packages.magic-wormhole-mailbox-server
- python310Packages.magic-wormhole-transit-relay
- python310Packages.txaio
- python311Packages.txaio
- tahoe-lafs
