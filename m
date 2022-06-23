From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.eth-typing: 3.0.0 -> 3.1.0
Date: Thu, 23 Jun 2022 20:29:09 +0000
Message-ID: <178775.r1017611590@nixpkgs.nixlore.dev>
In-Reply-To: <178775@nixpkgs.nixlore.dev>
References: <178775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178775#pullrequestreview-1017611590
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/178775

1 package failed to build:
electrum-grs

58 packages built:
buildbot buildbot-full buildbot-ui buildbot-worker electron-cash electrum electrum-ltc gnome-keysign grab-site magic-wormhole paperless-ngx python310Packages.autobahn python310Packages.channels python310Packages.channels-redis python310Packages.daphne python310Packages.eth-abi python310Packages.eth-account python310Packages.eth-keyfile python310Packages.eth-keys python310Packages.eth-rlp python310Packages.eth-typing python310Packages.eth-utils python310Packages.hexbytes python310Packages.labgrid python310Packages.magic-wormhole-mailbox-server python310Packages.magic-wormhole-transit-relay python310Packages.py-ecc python310Packages.py-eth-sig-utils python310Packages.rlp trezorctl trezor_agent python39Packages.autobahn python39Packages.buildbot python39Packages.buildbot-full python39Packages.buildbot-ui python39Packages.buildbot-worker python39Packages.channels python39Packages.channels-redis python39Packages.daphne python39Packages.eth-abi python39Packages.eth-account python39Packages.eth-keyfile python39Packages.eth-keys python39Packages.eth-rlp python39Packages.eth-typing python39Packages.eth-utils python39Packages.hexbytes python39Packages.labgrid python39Packages.magic-wormhole python39Packages.magic-wormhole-mailbox-server python39Packages.magic-wormhole-transit-relay python39Packages.manticore python39Packages.py-ecc python39Packages.py-eth-sig-utils python39Packages.rlp python39Packages.trezor python39Packages.trezor_agent tahoe-lafs
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
