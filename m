From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cbor2: 5.4.0 -> 5.4.1
Date: Mon, 02 Aug 2021 16:51:49 +0000
Message-ID: <132299.r720408449@nixpkgs.nixlore.dev>
In-Reply-To: <132299@nixpkgs.nixlore.dev>
References: <132299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132299#pullrequestreview-720408449
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failures are broken on target branch
```
https://github.com/NixOS/nixpkgs/pull/132299

1 package failed to build:
home-assistant

35 packages built:
buildbot buildbot-full buildbot-ui gnome-keysign grab-site iosevka magic-wormhole privacyidea python38Packages.autobahn python38Packages.buildbot python38Packages.buildbot-full python38Packages.buildbot-ui python38Packages.cbor2 python38Packages.channels python38Packages.channels-redis python38Packages.daphne python38Packages.labgrid python38Packages.magic-wormhole python38Packages.magic-wormhole-mailbox-server python38Packages.pubnub python38Packages.pubnubsub-handler python38Packages.yalexs python39Packages.autobahn python39Packages.cbor2 python39Packages.channels python39Packages.channels-redis python39Packages.daphne python39Packages.labgrid python39Packages.magic-wormhole-mailbox-server python39Packages.pubnub python39Packages.pubnubsub-handler python39Packages.yalexs remarshal spacevim tahoe-lafs
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
