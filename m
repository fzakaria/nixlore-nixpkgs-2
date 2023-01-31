From: "msm-code" <msm-code@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.eth-hash: fix build
Date: Tue, 31 Jan 2023 01:21:59 +0000
Message-ID: <213680.c1409607407@nixpkgs.nixlore.dev>
In-Reply-To: <213680@nixpkgs.nixlore.dev>
References: <213680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213680#issuecomment-1409607407
X-GitHub-Login: msm-code
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 213680` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- paperless
- paperless-ng

  15 packages failed to build:

- python310Packages.cairo-lang
- python310Packages.eth-account
- python310Packages.eth-keyfile
- python310Packages.eth-keys
- python310Packages.web3
- python311Packages.buildbot
- python311Packages.buildbot-full
- python311Packages.buildbot-ui
- python311Packages.cairo-lang
- python311Packages.eth-account
- python311Packages.eth-keyfile
- python311Packages.eth-keys
- python311Packages.magic-wormhole
- python311Packages.magic-wormhole-mailbox-server
- python311Packages.web3

  39 packages built:

- baserow
- buildbot (python310Packages.buildbot)
- buildbot-full (python310Packages.buildbot-full)
- buildbot-ui (python310Packages.buildbot-ui)
- buildbot-worker (python310Packages.buildbot-worker)
- gnome-keysign
- magic-wormhole (python310Packages.magic-wormhole)
- paperless-ngx
- python310Packages.autobahn
- python310Packages.channels
- python310Packages.channels-redis
- python310Packages.daphne
- python310Packages.eth-abi
- python310Packages.eth-hash
- python310Packages.eth-rlp
- python310Packages.eth-utils
- python310Packages.hexbytes
- python310Packages.labgrid
- python310Packages.magic-wormhole-mailbox-server
- python310Packages.magic-wormhole-transit-relay
- python310Packages.py-ecc
- python310Packages.py-eth-sig-utils
- python310Packages.rlp
- python311Packages.autobahn
- python311Packages.buildbot-worker
- python311Packages.channels
- python311Packages.channels-redis
- python311Packages.daphne
- python311Packages.eth-abi
- python311Packages.eth-hash
- python311Packages.eth-rlp
- python311Packages.eth-utils
- python311Packages.hexbytes
- python311Packages.labgrid
- python311Packages.magic-wormhole-transit-relay
- python311Packages.py-ecc
- python311Packages.py-eth-sig-utils
- python311Packages.rlp
- tahoe-lafs
